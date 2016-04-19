$(document).ajaxStart(
                    function () {
                        $('#main').block(
                        { message:  null} 
                        );
                    }
                    )
                    .ajaxStop(
                    function () { $('#main').unblock()}
                    );

$(document).ready(function () {
    // put all your jQuery goodness in here.
    $('input[name=startDate]').val($('input[name=startDate]').val().replace(/-/g, '/'));
    $('input[name=endDate]').val($('input[name=endDate]').val().replace(/-/g, '/'));
    loadEventState();
    }
    );

$(function(){
        $('#startDate').change(
            function () {
                //    loadEventState();
            }
            );
    $('#endDate').change(
            function () {
                loadEventState();
            }
            );
    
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

    $('#selectWeekView').hide();
    $('#selectMonthView').hide();
    $("input:radio[name=FilterType]").click(function () {
        $('#selectDateView').hide();
        $('#selectWeekView').hide();
        $('#selectMonthView').hide();
        var value = $(this).val();
        switch (value) {
            //default: 
            case 'date':
                $('input[name=searchDate]').val($('input[name=endDate]').val());
                $('#selectDateView').show();
                setDayDate();
                break;
            case 'weekno':
                $('#selectWeekView').show();
                setWeekDate();
                break;
            case 'month':
                $('#selectMonthView').show();
                setDefaultMonth();
                break;
        }
    });

    $("#searchDate").datepicker(
            {
                dateFormat: "yy/mm/dd",
                maxDate: "0",
                showOtherMonths: true,
                selectOtherMonths: true
            }
        );
    $("#searchDate").change(function () {
        setDayDate();
    });
    $('#Monthyear').change(function () {
        setMonthDate();
    });
    $('#Monthmonth').change(function () {
        setMonthDate();
    });
    $("#SearchFilter").click(
            function () {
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
        onSelect: function (dateText, inst) {
            var date = $(this).datepicker('getDate');

            wstart = new Date(date.getFullYear(), date.getMonth(), date.getDate() - date.getDay());
            wend = new Date(date.getFullYear(), date.getMonth(), date.getDate() - date.getDay() + 6);

            var ms = datetoString(wstart, "/");
            var me = datetoString(wend, "/");

            $('input[name=startDate]').val(ms).trigger('change');
            $('input[name=endDate]').val(me).trigger('change');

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

});


function loadEventState() {
    debug("loadEventState: Current Date");
    debug("startDate: " + $('input[name=startDate]').val());
    debug("enddate: " + $('input[name=endDate]').val());

    var rootid = $('input[name=rootid]').val();
    var roleid = $('input[name=roleid]').val();
    var startdate = new Date($('input[name=startDate]').val().replace(/-/g, '/'));
    var enddate = new Date($('input[name=endDate]').val().replace(/-/g, '/'));
    debug("Load Event State");
    debug("Startdate: " + startdate);
    debug("EndDate: " + enddate);
    var s = datetoString(startdate, "-");
    var e = datetoString(enddate, "-");

    $.ajax({
        type: 'GET',
        url: GetPath('Home/EventState'),
        data: {
            rootid: rootid,
            roleid: roleid,
            startdate: s,
            enddate: e
        },
        beforeSend: function () {
            // this is where we append a loading image
            //$('#ajax-panel').html('<div class="loading">@Html.Image("~/Content/images/loading.gif", "Loading..", Url)</div>');
        },
        success: function (data) {
            // successful request; do something with the data
            //$('#ajax-panel').empty();
            $("#EventState").html(data);
        },
        error: function (jqXHR, textStatus, errorThrown) {
            // failed request; give feedback to user
            $('#ajax-panel').html('<p class="error"><strong>Oops!</strong> Try that again in a few moments.</p><p>' + jqXHR.status + ' ' + jqXHR.statusText);
            $('#ajax-panel').dialog({
                height: 140,
                modal: true
            });
        }
    });
}


function ChangeRole(roleid) {
    $('input[name=roleid]').val(roleid);
    loadEventState();
}

function setWeekDate() {
    var filtertype = $('input[name=FilterType]:checked').val()
    var userselectDate = new Date($('input[name=startDate]').val());
    var wstart = new Date(userselectDate.getFullYear(), userselectDate.getMonth(), userselectDate.getDate() - userselectDate.getDay());
    var wend = new Date(userselectDate.getFullYear(), userselectDate.getMonth(), userselectDate.getDate() - userselectDate.getDay() + 6);

    var thisweekend = "";
    if (filtertype == "weekno") {
        debug("Set Default week date");

        var ws = datetoString(wstart, "/");
        var we = datetoString(wend, "/");
        $('#weekDate').val(ws + " - " + we);
        $('input[name=startDate]').val(ws).trigger('change');
        $('input[name=endDate]').val(we).trigger('change');
        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());
    }
}
function setDayDate() {
    var filtertype = $('input[name=FilterType]:checked').val()
    if (filtertype == "date") {
        $('input[name=startDate]').val($('input[name=searchDate]').val()).trigger('change');
        $('input[name=endDate]').val($('input[name=searchDate]').val()).trigger('change');

        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());
    }
}

function setDefaultMonth() {
    var filtertype = $('input[name=FilterType]:checked').val()

    if (filtertype == "month") {
        var userselectDate = new Date($('input[name=startDate]').val());
        $("#Monthyear").val(userselectDate.getFullYear());
        $("#Monthmonth").val(userselectDate.getMonth() + 1);
        setMonthDate();
    }
}

function setMonthDate() {
    var filtertype = $('input[name=FilterType]:checked').val()

    if (filtertype == "month") {
        debug("set month");

        var firstday = new Date(parseInt($('#Monthyear').val()), parseInt($('#Monthmonth').val()) - 1, 1);
        var lastday = new Date(parseInt($('#Monthyear').val()), parseInt($('#Monthmonth').val()), 0);

        var ms = datetoString(firstday, "/");
        var me = datetoString(lastday, "/");

        $('input[name=startDate]').val(ms).trigger('change');
        $('input[name=endDate]').val(me).trigger('change');

        debug("Current Date");
        debug("startDate: " + $('input[name=startDate]').val());
        debug("enddate: " + $('input[name=endDate]').val());
    }
}



