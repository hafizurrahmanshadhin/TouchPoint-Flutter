import 'package:rxdart/subjects.dart';
import 'package:tbriggs/features/add_touchpnt/data/rx_add/rx.dart';
import 'package:tbriggs/features/add_touchpnt/model/addTouchpointResponseModel.dart';
import 'package:tbriggs/features/auth/data/rx_login/rx.dart';
import 'package:tbriggs/features/auth/data/rx_logout/rx.dart';
import 'package:tbriggs/features/auth/model/loginModel.dart';
import 'package:tbriggs/features/home/data/rx_delete_touchpoint/rx.dart';
import 'package:tbriggs/features/home/data/rx_get_all_touchpoint/rx.dart';
import 'package:tbriggs/features/home/data/rx_get_business_touchpoint/rx.dart';
import 'package:tbriggs/features/home/data/rx_get_personal_touchpoint/rx.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/features/notification/data/rx_firebase_add_token/rx.dart';
import 'package:tbriggs/features/notification/data/rx_notification/rx.dart';
import 'package:tbriggs/features/notification/model/notification_model.dart';
import 'package:tbriggs/features/profile/data/rx_activity_chart/rx.dart';
import 'package:tbriggs/features/profile/data/rx_getprofile/rx.dart';
import 'package:tbriggs/features/profile/model/ActivitychartModeldart';
import 'package:tbriggs/features/profile/model/profileModel.dart';
import 'package:tbriggs/features/subscription/data/rx_choose_subscription/rx.dart';
import 'package:tbriggs/features/subscription/data/rx_subscription/rx.dart';
import 'package:tbriggs/features/subscription/model/chooseSubscriptionModel.dart';
import 'package:tbriggs/features/subscription/model/subscriptionModel.dart';

import 'package:tbriggs/features/touchpoint/data/rx_get_details_touchpoint/rx.dart';
import 'package:tbriggs/features/touchpoint/data/rx_reset_touchpoint/rx.dart';
import 'package:tbriggs/features/touchpoint/model/ResettouchpointModel.dart';
import 'package:tbriggs/features/touchpoint/model/detailsOfTouchpointModel.dart';

import 'package:tbriggs/features/touchpoint/data/rx_completed_touchpoint/rx.dart';
import 'package:tbriggs/features/touchpoint/data/rx_upcoming_touchpoint/rx.dart';
import 'package:tbriggs/features/touchpoint/model/completed_touchpoint_Model.dart';
import 'package:tbriggs/features/touchpoint/model/upcoming_touchpoint_Model.dart';

import 'package:tbriggs/features/update_touch_point/data/rx_touchpoint_summary/rx.dart';
import 'package:tbriggs/features/update_touch_point/data/rx_upate_touchpoint/rx.dart';
import 'package:tbriggs/features/update_touch_point/model/touchpoint_summary_model.dart';
import 'package:tbriggs/features/update_touch_point/model/update_touchpoint_model.dart';

LoginRx getLoginRxObj =
    LoginRx(empty: LoginModel(), dataFetcher: BehaviorSubject<LoginModel>());

LogOutRX getLogOutRXBoj =
    LogOutRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetSubscriptionPlanRx getSubscriptionPlanRxObj = GetSubscriptionPlanRx(
    empty: SubscriptionsModel(),
    dataFetcher: BehaviorSubject<SubscriptionsModel>());

ChooseSubscriptionRx chooseSubscriptionRxObj = ChooseSubscriptionRx(
    empty: ChoosesubscriptionsModel(),
    dataFetcher: BehaviorSubject<ChoosesubscriptionsModel>());
AddtouchRx addtouchRxobj = AddtouchRx(
    empty: AddTouchpointResponseModel(),
    dataFetcher: BehaviorSubject<AddTouchpointResponseModel>());

DeletetouchpointApiRx deletetouchpointApiRxObj =
    DeletetouchpointApiRx(empty: {}, dataFetcher: BehaviorSubject());

GetAllTouchpointlistRx getAllTouchpointlistRxObj = GetAllTouchpointlistRx(
    empty: TouchpointListModel(),
    dataFetcher: BehaviorSubject<TouchpointListModel>());

GetBusinessTouchpointRx getBusinessTouchpointRxObj = GetBusinessTouchpointRx(
    empty: TouchpointListModel(),
    dataFetcher: BehaviorSubject<TouchpointListModel>());

GetPersonaltouchpointRX getPersonaltouchpointRXObj = GetPersonaltouchpointRX(
    empty: TouchpointListModel(),
    dataFetcher: BehaviorSubject<TouchpointListModel>());

GetTouchpointSummaryRX getTouchpointSummaryRXObj = GetTouchpointSummaryRX(
    empty: TouchPointSummaryModel(),
    dataFetcher: BehaviorSubject<TouchPointSummaryModel>());

UpadateTouchPointRx upadateTouchPointRxObj = UpadateTouchPointRx(
    empty: UpdateTouchPointModel(),
    dataFetcher: BehaviorSubject<UpdateTouchPointModel>());

GetDetailstouchpointRX getDetailstouchpointRXObj = GetDetailstouchpointRX(
    empty: DetailsoftouchpointModel(),
    dataFetcher: BehaviorSubject<DetailsoftouchpointModel>());

GetcompletedtouchpointRx getcompletedtouchpointRxObj = GetcompletedtouchpointRx(
    empty: CompletedTouchPointModel(),
    dataFetcher: BehaviorSubject<CompletedTouchPointModel>());

GetUpcomingTouhpointRx getUpcomingTouhpointRxObj = GetUpcomingTouhpointRx(
    empty: UpcomingTouchpointmodel(),
    dataFetcher: BehaviorSubject<UpcomingTouchpointmodel>());

GetProfileRx getProfileRxObj = GetProfileRx(
    empty: Profilemodel(), dataFetcher: BehaviorSubject<Profilemodel>());

ResettouchpointRx resettouchpointRxobj = ResettouchpointRx(
    empty: ResettouchpointModel(),
    dataFetcher: BehaviorSubject<ResettouchpointModel>());
ActivitytouchpointchartRxObj activitytouchpointchartRxObj =
    ActivitytouchpointchartRxObj(
        empty: ActivitychartModel(),
        dataFetcher: BehaviorSubject<ActivitychartModel>());

GetNotificationRx getNotificationRxObj = GetNotificationRx(
    empty: NotificationModel(),
    dataFetcher: BehaviorSubject<NotificationModel>());

PostDeviceTokenRX postDeviceTokenRxObj =
    PostDeviceTokenRX(empty: {}, dataFetcher: BehaviorSubject<Map>());
