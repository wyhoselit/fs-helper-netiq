
$(document).ready(function () {
    // put all your jQuery goodness in here.
    $('input[name=startDate]').val($('input[name=startDate]').val().replace(/-/g, '/'));
    $('input[name=endDate]').val($('input[name=endDate]').val().replace(/-/g, '/'));

    //debug("default startDate: " + $('input[name=startDate]').val().replace(/-/g, '/'));
    //debug("default endDate: " + $('input[name=endDate]').val().replace(/-/g, '/'));

    $("#date-slider").dateRangeSlider(
        {

            bounds: {
                min: new Date(new Date().setDate(-100)),
                max: new Date()
            },
            Setp: {
                days: 1
            },
            defaultValues:
            {
                min: new Date($('input[name=startDate]').val()),
                max: new Date($('input[name=endDate]').val())
            }
        }
        );




    $("#date-slider").bind("userValuesChanged ValuesChanged", function (e, ui) {
        var sDate = ui.values.min;
        var eDate = ui.values.max;
        debug("User Change Date Range: " + e.type + ">>" + datetoString(sDate, "/") + "~" + datetoString(eDate, "/"));

        var ms = datetoString(sDate, "/");
        var me = datetoString(eDate, "/");

        $('input[name=startDate]').val(ms);
        $('input[name=endDate]').val(me);

        loadEventState();
    });

    //    $("#date-slider").bind("valuesChanging", function (e, ui) {
    //        var sDate = ui.values.min;
    //        var eDate = ui.values.max;
    //        debug("User Change Date Range: " + e.type + ">>" + datetoString(sDate, "/") + "~" + datetoString(eDate, "/"));

    //        // var ms = datetoString(sDate, "/");
    //        // var me = datetoString(eDate, "/");

    //       //  $('input[name=startDate]').val(ms);
    //       // $('input[name=endDate]').val(me);
    //    });

    $("#FilterType").buttonset();

    $('button:submit').button({
        icons: {
            secondary: 'ui-icon-search'
        }
    });

    $('#FilterSearch').button({
        icons: {
            secondary: 'ui-icon-search'
        }
    });

    $("#FilterMonth").button({
        icons: {
            primary: 'ui-icon-month', secondary: null
        }
    });

    $("#FilterWeek").button({
        icons: {
            primary: 'ui-icon-week', secondary: null
        }
    });

    $("#FilterDate").button({
        icons: {
            primary: 'ui-icon-date', secondary: null
        }
    });
    // alert(startdate.toJSON());
    // alert(enddate.toJSON());

    //$('#EventState').load('/Home/EventState?rootid=' + rootid + '&startdate=' + startdate.toJSON() + '&enddate=' + enddate.toJSON());
    //loadEventState();

    $('#selectWeekView').hide();
    $('#selectMonthView').hide();
    //        http://blogs.msdn.com/b/rickandy/archive/2012/01/09/cascasding-dropdownlist-in-asp-net-mvc.aspx

    // http://stackoverflow.com/questions/986120/how-to-get-select-radiobutton-value-using-its-name-in-jquery
    $("input:radio[name=FilterType]").click(function () {
        $('#selectDateView').hide();
        $('#selectWeekView').hide();
        $('#selectMonthView').hide();
        var value = $(this).val();
        switch (value) {
            //default:                                                                            
            case 'date':
                //                $("#date-slider").dateRangeSlider(
                //                                "option",
                //                                "step",
                //                                {
                //                                    days: 1 
                //                                });

                $('input[name=searchDate]').val($('input[name=endDate]').val());
                $('#selectDateView').show();
                setDayDate();
                break;
            case 'weekno':
                //                $("#date-slider").dateRangeSlider(
                //                                "option",
                //                                "step",
                //                                {
                //                                    days: 7
                //                                });


                $('#selectWeekView').show();
                setWeekDate();
                break;
            case 'month':
                //                $("#date-slider").dateRangeSlider(
                //                                "option",
                //                                "step",
                //                                {
                //                                    months: 1
                //                                });
                $('#selectMonthView').show();
                setDefaultMonth();
                break;
        }
    });

    $("#searchDate").datepicker(
            {
                dateFormat: "yy/mm/dd",
                maxDate: "0"
            }
        );
    $("#searchDate").change(function () {
        setDayDate();
        //alert($('input[name=startDate]').val());
    });
    $('#Monthyear').change(function () {
        setMonthDate();
        //alert($('input[name=startDate]').val());
    });
    $('#Monthmonth').change(function () {
        setMonthDate();
        //alert($('input[name=startDate]').val());
    });
    $("#SearchFilter").click(
            function () {
                //http://api.jquery.com/val/
                debug("Click Filter");
                loadEventState();
                return false;
            }
        );
    var wstart;
    var wend;

    var selectCurrentWeek = function () {
        window.setTimeout(function () {
            $('.weekDate').find('.ui-datepicker-current-day a').addClass('ui-state-active')
        }, 1);
    }

    $('#weekDate').datepicker({
        showOtherMonths: true,
        selectOtherMonths: true,
        dateFormat: "yy/mm/dd",
        maxDate: "0",
        showWeek: true,
        onSelect: function (dateText, inst) {
            //dateText('.ui-datepicker-calendar tr').live('mousemove', function () { $(this).find('td a').addClass('ui-state-hover'); });
            // $('#weekDate .ui-datepicker-calendar tr').live('mouseleave', function () { $(this).find('td a').removeClass('ui-state-hover'); });

            var date = $(this).datepicker('getDate');

            wstart = new Date(date.getFullYear(), date.getMonth(), date.getDate() - date.getDay());
            wend = new Date(date.getFullYear(), date.getMonth(), date.getDate() - date.getDay() + 6);

            $("#date-slider").dateRangeSlider("values", wstart, wend);

            $('input[name=startDate]').val(wstart);
            $('input[name=endDate]').val(wend);
            var dateFormat = inst.settings.dateFormat || $.datepicker._defaults.dateFormat;
            $('#weekDate').val($.datepicker.formatDate(dateFormat, wstart, inst.settings) + '-' + $.datepicker.formatDate(dateFormat, wend, inst.settings));

            selectCurrentWeek();
        },
        beforeShowDay: function (date) {

            var cssClass = '';
            if (date >= wstart && date <= wend)
                cssClass = 'ui-datepicker-current-day';
            return [true, cssClass];
        },
        onChangeMonthYear: function (year, month, inst) {
            selectCurrentWeek();
        }
    });
    //need to get weekdate or reset this
    // $('.ui-datepicker-calendar tr').live('mousemove', function () { $(this).find('td a').addClass('ui-state-hover'); });
    // $('.ui-datepicker-calendar tr').live('mouseleave', function () { $(this).find('td a').removeClass('ui-state-hover'); });



    function loadEventState() {

        debug("loadEventState: Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());

        var rootid = $('input[name=rootid]').val();
        var startdate = new Date($('input[name=startDate]').val().replace(/-/g, '/'));
        var enddate = new Date($('input[name=endDate]').val().replace(/-/g, '/'));
        debug("Load Event State");
        debug("Startdate: " + startdate);
        debug("EndDate: " + enddate);
        var s = datetoString(startdate, "-");
        var e = datetoString(enddate, "-");

        $('.loading').ajaxStart(function () {
            $(this).show();
        });
        debug("Show this: " + GetPath('Home/EventState?rootid=' + rootid + '&startdate=' + s) + '&enddate=' + e + "<BR />")
        $('#EventState').load(GetPath('Home/EventState?rootid=' + rootid + '&startdate=' + s + '&enddate=' + e)
            , function (response, status, xhr) {
                // $("#log").append('<BR /> ' + status + '->' + xhr.status);
                if (status == "error") {
                    var msg = "Error on get Server Event State: ";


                    $("#error").html(msg + "<BR/>" + xhr.status + " " + xhr.statusText);
                    $("#error").dialog({
                        height: 140,
                        modal: true
                    });
                    debug("Error: " + response);
                    $("#EventState").html(msg + "<BR/>" + xhr.statusText);
                }
                $('.loading').hide();

            });
        $('.loading').ajaxStop(function () {
            $(this).hide();
            //$('#log').hide();
        });

    }

}
    );

function setWeekDate() {
    var $filtertype = $('input[name=FilterType]:checked').val()
    var userselectDate = new Date($('input[name=startDate]').val());
    var wstart = new Date(userselectDate.getFullYear(), userselectDate.getMonth(), userselectDate.getDate() - userselectDate.getDay());
    var wend = new Date(userselectDate.getFullYear(), userselectDate.getMonth(), userselectDate.getDate() - userselectDate.getDay() + 6);

    $("#date-slider").dateRangeSlider("values", wstart, wend);


    var thisweekend = "";
    if ($filtertype == "weekno") {
        debug("Set Default week date");
        var ws = wstart.getFullYear() + "/" + (wstart.getMonth()+1) + "/" + wstart.getDate();
        var we = wend.getFullYear() + "/" + (wend.getMonth()+1) + "/" + wend.getDate();
        $('#weekDate').val( ws + " - " + we);
        $('input[name=startDate]').val(ws);
        $('input[name=endDate]').val(we);
        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());
    }
}
function setDayDate() {
    var $filtertype = $('input[name=FilterType]:checked').val()
    if ($filtertype == "date") {
        $('input[name=startDate]').val($('input[name=searchDate]').val());
        $('input[name=endDate]').val($('input[name=searchDate]').val());

        $("#date-slider").dateRangeSlider("values", new Date($('input[name=startDate]').val()), new Date($('input[name=startDate]').val()));

        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());

    }
}

function setDefaultMonth() {

    var userselectDate = new Date($('input[name=startDate]').val());
    $("#Monthyear").val(userselectDate.getFullYear());
    $("#Monthmonth").val(userselectDate.getMonth() + 1);
    setMonthDate();
}

function setMonthDate() {
    var $filtertype = $('input[name=FilterType]:checked').val()


    if ($filtertype == "month") {
        debug("set month");

        var firstday = new Date(parseInt($('#Monthyear').val()), parseInt($('#Monthmonth').val()) - 1, 1);
        var lastday = new Date(parseInt($('#Monthyear').val()), parseInt($('#Monthmonth').val()), 0);
        
        $("#date-slider").dateRangeSlider("values", firstday, lastday);

        var ms = datetoString(firstday,"/");
        var me = datetoString(lastday,"/"); 
       
        $('input[name=startDate]').val(ms);
        $('input[name=endDate]').val(me);

        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());
    }
}
