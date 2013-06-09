// -------------------------------------------------- The Views ---------------------------------------------------- //

obstquiz.views.QuizListView  = Backbone.View.extend({
    tagName: 'ul',
    id: 'quizzes-list',
    attributes: {"data-role": 'listview'},

    initialize: function() {
        this.template = _.template($('#activity-list-item-template').html());

        var ko = this;

        this.model.findByAvailable(obstquiz.currentGuid(), function() {
            ko.render();
        });
    },

    render: function()
    {
        var container = this.options.viewContainer,
            quizzes = this.model,
            template = this.template,
            listView = $(this.el);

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

        var renderedContent = this.template(this.model.toJSON());

        container.html(renderedContent);
        container.trigger('pagecreate');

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
        container.trigger('pagecreate');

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

        var ko = this;

        this.model.findOptionsByQuestion(this.options.questionid, function() {
            ko.render();
        });
    },

    render: function()
    {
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

obstquiz.views.QuestionPageImages  = Backbone.View.extend({
    tagName: 'ul',
    id: 'question-images-real',
    attributes: {"class": 'gallery'},

    initialize: function() {
        this.template = _.template($('#question-template-image').html());
    },

    render: function(callback)
    {
        var self = this;

        this.model.findImagesByQuestion(this.options.questionid, function(numQuestions) {
            var container = self.options.viewContainer,
                qOptions = self.model,
                template = self.template,
                listView = $(self.el);

            $(self.el).empty();
            qOptions.each(function(qopt){
                var renderedItem = template(qopt.toJSON()),
                    $renderedItem = $(renderedItem);  //convert the html into an jQuery object
                listView.append($renderedItem);
            });
            container.html($(self.el));
            container.trigger('create');

            callback(numQuestions);

            return self;
        });
    }
});
