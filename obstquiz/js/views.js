// -------------------------------------------------- The Views ---------------------------------------------------- //

directory.views.QuizListView  = Backbone.View.extend({
    tagName: 'ul',
    id: 'activities-list',
    attributes: {"data-role": 'listview'},

    initialize: function() {
//        this.collection.bind('add', this.render, this);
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
            activities = this.model,
            template = this.template,
            listView = $(this.el);

        console.log('QuizzesListView render: %s', activities.length);
        $(this.el).empty();
        activities.each(function(activity){
            console.log('QuizzesListView renderssssss: %o', activity);
            var renderedItem = template(activity.toJSON()),
                $renderedItem = $(renderedItem);  //convert the html into an jQuery object
//            $renderedItem.jqmData('activityId', activity.get('id'));  //set the data on it for use in the click event
//            $renderedItem.bind('click', function(){
//                //set the activity id on the page element for use in the details pagebeforeshow event
//                $('#activity-details').jqmData('activityId', $(this).jqmData('activityId'));  //'this' represents the element being clicked
//            });
            listView.append($renderedItem);
        });
        container.html($(this.el));
        container.trigger('create');
        return this;
    }
});

directory.views.QuestionPage = Backbone.View.extend({
    //since this template will render inside a div, we don't need to specify a tagname
    initialize: function() {
        this.template = _.template($('#activity-details-template').html());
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
