


$(document).bind("mobileinit", function () {
    console.log('mobileinit');

    $.mobile.page.prototype.options.contentTheme = "c";
    $.mobile.page.prototype.options.headerTheme = "b";
    $.mobile.page.prototype.options.footerTheme = "b";

    $.extend(  $.mobile , {
        defaultPageTransition: "slide"

    });
});