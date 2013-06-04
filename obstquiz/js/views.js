// -------------------------------------------------- The Views ---------------------------------------------------- //

obstquiz.views.QuizListView  = Backbone.View.extend({
    tagName: 'ul',
    id: 'quizzes-list',
    attributes: {"data-role": 'listview'},

    initialize: function() {
        this.template = _.template($('#activity-list-item-template').html());

        var ko = this;

        this.model.findByAvailable(function() {
            ko.render();
        });
    },

    render: function()
    {
        console.log('QuizzesListView render');
        var container = this.options.viewContainer,
            quizzes = this.model,
            template = this.template,
            listView = $(this.el);

        console.log('QuizzesListView render: %s', quizzes.length);
        $(this.el).empty();
        quizzes.each(function(quiz){
            var renderedItem = template(quiz.toJSON()),
                $renderedItem = $(renderedItem);  //convert the html into an jQuery object
            listView.append($renderedItem);
        });
        container.html($(this.el));
        container.trigger('create');
        return this;
    }
});

obstquiz.views.QuestionAnswer = Backbone.View.extend({
    //since this template will render inside a div, we don't need to specify a tagname
    initialize: function() {
        this.template = _.template($('#question-answer-template').html());
    },

    render: function()
    {
        var container = this.options.viewContainer;

        console.log("QuestionAnswer.render: %o", this.model.get("explanation"));

        var renderedContent = this.template(this.model.toJSON());

        container.html(renderedContent);
        container.trigger('create');
        return this;
    }
});

obstquiz.views.QuestionAnswerOptions  = Backbone.View.extend({
    tagName: 'ul',
    id: 'question-answer-options',
    attributes: {"data-role": 'listview', "data-inset": 'true', "data-iconpos": 'right'},

    initialize: function() {
        this.template = _.template($('#question-answer-option-template').html());

        console.log("QuestionAnswerOptions: %o",this);

        this.render();
    },

    render: function()
    {
        console.log('QuestionAnswerOptions render');
        var container = this.options.viewContainer,
            qOptions = this.model,
            template = this.template,
            listView = $(this.el);

        $(this.el).empty();
        qOptions.each(function(qopt){
            var renderedItem = template(qopt.toJSON()),
                $renderedItem = $(renderedItem);  //convert the html into an jQuery object
            listView.append($renderedItem);
        });
        container.html($(this.el));
        container.trigger('create');
        return this;
    }
});

obstquiz.views.QuestionPage = Backbone.View.extend({
    //since this template will render inside a div, we don't need to specify a tagname
    initialize: function() {
        this.template = _.template($('#question-template').html());
    },

    render: function()
    {
        var container = this.options.viewContainer;

        console.log("QuestionPage.render: %o", this.model.get("qtext"));

        var renderedContent = this.template(this.model.toJSON());

        container.html(renderedContent);
        container.trigger('create');
        return this;
    }
});

obstquiz.views.ReportPage = Backbone.View.extend({
    //since this template will render inside a div, we don't need to specify a tagname
    initialize: function() {
        this.template = _.template($('#report-template').html());
    },

    render: function()
    {
        var container = this.options.viewContainer;

        console.log("ReportPage.render: %o", this.model);

        var renderedContent = this.template(this.model.toJSON());

        container.html(renderedContent);
        container.trigger('create');
        return this;
    }
});

obstquiz.views.QuestionPageOptions  = Backbone.View.extend({
    tagName: 'fieldset',
    id: 'question-options',
    attributes: {"data-role": 'controlgroup', "data-iconpos": 'right'},

    initialize: function() {
        this.template = _.template($('#question-template-checkbox').html());

        console.log("QuestionPageOptions: %o",this);
        var ko = this;

        this.model.findOptionsByQuestion(this.options.question_id, function() {
            ko.render();
        });
    },

    render: function()
    {
        console.log('QuestionPageOptions render');
        var container = this.options.viewContainer,
            qOptions = this.model,
            template = this.template,
            listView = $(this.el);

        console.log('QuestionPageOptions render: %s %o', quizzes.length, container);
        $(this.el).empty();
        qOptions.each(function(qopt){
            console.log('QuestionPageOptions render: %o', qopt);
            var renderedItem = template(qopt.toJSON()),
                $renderedItem = $(renderedItem);  //convert the html into an jQuery object
            listView.append($renderedItem);
        });
        container.html($(this.el));
        container.trigger('create');
        return this;
    }
});
