// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Buy now`
  String get buyNow {
    return Intl.message('Buy now', name: 'buyNow', desc: '', args: []);
  }

  /// `Discover Arabian Islamic wear for every occasion`
  String get homeHeadline {
    return Intl.message(
      'Discover Arabian Islamic wear for every occasion',
      name: 'homeHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `No products in this category yet`
  String get noProductsInCategory {
    return Intl.message(
      'No products in this category yet',
      name: 'noProductsInCategory',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get categoryAll {
    return Intl.message('All', name: 'categoryAll', desc: '', args: []);
  }

  /// `Abaya`
  String get categoryAbaya {
    return Intl.message('Abaya', name: 'categoryAbaya', desc: '', args: []);
  }

  /// `Accessories`
  String get categoryAccessories {
    return Intl.message(
      'Accessories',
      name: 'categoryAccessories',
      desc: '',
      args: [],
    );
  }

  /// `Hajj & Umrah`
  String get categoryHajiUmrah {
    return Intl.message(
      'Hajj & Umrah',
      name: 'categoryHajiUmrah',
      desc: '',
      args: [],
    );
  }

  /// `Jubah`
  String get categoryJubah {
    return Intl.message('Jubah', name: 'categoryJubah', desc: '', args: []);
  }

  /// `Kopiah & Songkok`
  String get categoryKopiahSongkok {
    return Intl.message(
      'Kopiah & Songkok',
      name: 'categoryKopiahSongkok',
      desc: '',
      args: [],
    );
  }

  /// `Kurta`
  String get categoryKurta {
    return Intl.message('Kurta', name: 'categoryKurta', desc: '', args: []);
  }

  /// `Perfume`
  String get categoryPerfume {
    return Intl.message('Perfume', name: 'categoryPerfume', desc: '', args: []);
  }

  /// `Prayer mats`
  String get categorySejadah {
    return Intl.message(
      'Prayer mats',
      name: 'categorySejadah',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Light`
  String get themeLight {
    return Intl.message('Light', name: 'themeLight', desc: '', args: []);
  }

  /// `Dark`
  String get themeDark {
    return Intl.message('Dark', name: 'themeDark', desc: '', args: []);
  }

  /// `System`
  String get themeSystem {
    return Intl.message('System', name: 'themeSystem', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Log out?`
  String get logoutConfirmTitle {
    return Intl.message(
      'Log out?',
      name: 'logoutConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out of your account?`
  String get logoutConfirmMessage {
    return Intl.message(
      'Are you sure you want to log out of your account?',
      name: 'logoutConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `No favourites yet`
  String get noFavourites {
    return Intl.message(
      'No favourites yet',
      name: 'noFavourites',
      desc: '',
      args: [],
    );
  }

  /// `Tap the heart on any product to save it here.`
  String get noFavouritesHint {
    return Intl.message(
      'Tap the heart on any product to save it here.',
      name: 'noFavouritesHint',
      desc: '',
      args: [],
    );
  }

  /// `No orders yet`
  String get noOrders {
    return Intl.message('No orders yet', name: 'noOrders', desc: '', args: []);
  }

  /// `Your orders will appear here after you check out.`
  String get noOrdersHint {
    return Intl.message(
      'Your orders will appear here after you check out.',
      name: 'noOrdersHint',
      desc: '',
      args: [],
    );
  }

  /// `Sample orders for testing (shown only in debug mode)`
  String get sampleOrdersNote {
    return Intl.message(
      'Sample orders for testing (shown only in debug mode)',
      name: 'sampleOrdersNote',
      desc: '',
      args: [],
    );
  }

  /// `{count} items`
  String itemsCount(Object count) {
    return Intl.message(
      '$count items',
      name: 'itemsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Qty {count}`
  String quantityShort(Object count) {
    return Intl.message(
      'Qty $count',
      name: 'quantityShort',
      desc: '',
      args: [count],
    );
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Order placed`
  String get orderPlaced {
    return Intl.message(
      'Order placed',
      name: 'orderPlaced',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message('Cancelled', name: 'cancelled', desc: '', args: []);
  }

  /// `View details`
  String get viewDetails {
    return Intl.message(
      'View details',
      name: 'viewDetails',
      desc: '',
      args: [],
    );
  }

  /// `Hide details`
  String get hideDetails {
    return Intl.message(
      'Hide details',
      name: 'hideDetails',
      desc: '',
      args: [],
    );
  }

  /// `Shipping address`
  String get shippingAddress {
    return Intl.message(
      'Shipping address',
      name: 'shippingAddress',
      desc: '',
      args: [],
    );
  }

  /// `Payment method`
  String get paymentMethod {
    return Intl.message(
      'Payment method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Saved cards`
  String get savedCards {
    return Intl.message('Saved cards', name: 'savedCards', desc: '', args: []);
  }

  /// `Payment methods`
  String get paymentMethods {
    return Intl.message(
      'Payment methods',
      name: 'paymentMethods',
      desc: '',
      args: [],
    );
  }

  /// `Cash on delivery`
  String get cashOnDelivery {
    return Intl.message(
      'Cash on delivery',
      name: 'cashOnDelivery',
      desc: '',
      args: [],
    );
  }

  /// `Credit / debit card`
  String get creditCard {
    return Intl.message(
      'Credit / debit card',
      name: 'creditCard',
      desc: '',
      args: [],
    );
  }

  /// `Online banking (FPX)`
  String get onlineBanking {
    return Intl.message(
      'Online banking (FPX)',
      name: 'onlineBanking',
      desc: '',
      args: [],
    );
  }

  /// `E-wallet`
  String get eWallet {
    return Intl.message('E-wallet', name: 'eWallet', desc: '', args: []);
  }

  /// `Default`
  String get defaultLabel {
    return Intl.message('Default', name: 'defaultLabel', desc: '', args: []);
  }

  /// `{rating} Rating`
  String ratingValue(Object rating) {
    return Intl.message(
      '$rating Rating',
      name: 'ratingValue',
      desc: '',
      args: [rating],
    );
  }

  /// `Read more`
  String get readMore {
    return Intl.message('Read more', name: 'readMore', desc: '', args: []);
  }

  /// `Show less`
  String get readLess {
    return Intl.message('Show less', name: 'readLess', desc: '', args: []);
  }

  /// `Size`
  String get size {
    return Intl.message('Size', name: 'size', desc: '', args: []);
  }

  /// `Colour`
  String get color {
    return Intl.message('Colour', name: 'color', desc: '', args: []);
  }

  /// `Product details`
  String get productDetails {
    return Intl.message(
      'Product details',
      name: 'productDetails',
      desc: '',
      args: [],
    );
  }

  /// `Discover`
  String get discover {
    return Intl.message('Discover', name: 'discover', desc: '', args: []);
  }

  /// `Recent searches`
  String get recentSearches {
    return Intl.message(
      'Recent searches',
      name: 'recentSearches',
      desc: '',
      args: [],
    );
  }

  /// `Clear all`
  String get clearAll {
    return Intl.message('Clear all', name: 'clearAll', desc: '', args: []);
  }

  /// `Find jubah, abaya, perfumes and more`
  String get searchEmptyHint {
    return Intl.message(
      'Find jubah, abaya, perfumes and more',
      name: 'searchEmptyHint',
      desc: '',
      args: [],
    );
  }

  /// `Pay now online`
  String get payOnline {
    return Intl.message(
      'Pay now online',
      name: 'payOnline',
      desc: '',
      args: [],
    );
  }

  /// `Pay when your order arrives`
  String get codSubtitle {
    return Intl.message(
      'Pay when your order arrives',
      name: 'codSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose your payment method in the next step`
  String get payOnlineSubtitle {
    return Intl.message(
      'Choose your payment method in the next step',
      name: 'payOnlineSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email (optional)`
  String get emailOptional {
    return Intl.message(
      'Email (optional)',
      name: 'emailOptional',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Phone number`
  String get phoneNumber {
    return Intl.message(
      'Phone number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid phone number`
  String get invalidPhone {
    return Intl.message(
      'Enter a valid phone number',
      name: 'invalidPhone',
      desc: '',
      args: [],
    );
  }

  /// `Floor, apartment no...`
  String get addressDetails {
    return Intl.message(
      'Floor, apartment no...',
      name: 'addressDetails',
      desc: '',
      args: [],
    );
  }

  /// `Save address`
  String get saveAddress {
    return Intl.message(
      'Save address',
      name: 'saveAddress',
      desc: '',
      args: [],
    );
  }

  /// `Choose a payment method:`
  String get choosePaymentMethod {
    return Intl.message(
      'Choose a payment method:',
      name: 'choosePaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Pick the payment method that suits you`
  String get choosePaymentHint {
    return Intl.message(
      'Pick the payment method that suits you',
      name: 'choosePaymentHint',
      desc: '',
      args: [],
    );
  }

  /// `CVV`
  String get cvv {
    return Intl.message('CVV', name: 'cvv', desc: '', args: []);
  }

  /// `Enter a valid card number`
  String get invalidCardNumber {
    return Intl.message(
      'Enter a valid card number',
      name: 'invalidCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid date (MM/YY)`
  String get invalidExpiry {
    return Intl.message(
      'Enter a valid date (MM/YY)',
      name: 'invalidExpiry',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid CVV`
  String get invalidCvv {
    return Intl.message(
      'Enter a valid CVV',
      name: 'invalidCvv',
      desc: '',
      args: [],
    );
  }

  /// `Coming soon. Please choose a card or cash on delivery.`
  String get comingSoon {
    return Intl.message(
      'Coming soon. Please choose a card or cash on delivery.',
      name: 'comingSoon',
      desc: '',
      args: [],
    );
  }

  /// `Confirm & continue`
  String get confirmAndContinue {
    return Intl.message(
      'Confirm & continue',
      name: 'confirmAndContinue',
      desc: '',
      args: [],
    );
  }

  /// `Order summary`
  String get orderSummary {
    return Intl.message(
      'Order summary',
      name: 'orderSummary',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Please confirm your order`
  String get pleaseConfirmOrder {
    return Intl.message(
      'Please confirm your order',
      name: 'pleaseConfirmOrder',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Confirm order`
  String get confirmOrder {
    return Intl.message(
      'Confirm order',
      name: 'confirmOrder',
      desc: '',
      args: [],
    );
  }

  /// `Order placed successfully!`
  String get orderSuccess {
    return Intl.message(
      'Order placed successfully!',
      name: 'orderSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Order tracking`
  String get orderTracking {
    return Intl.message(
      'Order tracking',
      name: 'orderTracking',
      desc: '',
      args: [],
    );
  }

  /// `Your cart is empty`
  String get emptyCartCheckout {
    return Intl.message(
      'Your cart is empty',
      name: 'emptyCartCheckout',
      desc: '',
      args: [],
    );
  }

  /// `Write a review`
  String get writeReview {
    return Intl.message(
      'Write a review',
      name: 'writeReview',
      desc: '',
      args: [],
    );
  }

  /// `Edit your review`
  String get editReview {
    return Intl.message(
      'Edit your review',
      name: 'editReview',
      desc: '',
      args: [],
    );
  }

  /// `Your rating`
  String get yourRating {
    return Intl.message('Your rating', name: 'yourRating', desc: '', args: []);
  }

  /// `Tap a star to rate`
  String get tapToRate {
    return Intl.message(
      'Tap a star to rate',
      name: 'tapToRate',
      desc: '',
      args: [],
    );
  }

  /// `Tell others what you think (optional)`
  String get reviewHint {
    return Intl.message(
      'Tell others what you think (optional)',
      name: 'reviewHint',
      desc: '',
      args: [],
    );
  }

  /// `Submit review`
  String get submitReview {
    return Intl.message(
      'Submit review',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Thanks! Your review was posted`
  String get reviewPosted {
    return Intl.message(
      'Thanks! Your review was posted',
      name: 'reviewPosted',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a rating`
  String get chooseRatingFirst {
    return Intl.message(
      'Please choose a rating',
      name: 'chooseRatingFirst',
      desc: '',
      args: [],
    );
  }

  /// `No reviews yet`
  String get noReviewsYet {
    return Intl.message(
      'No reviews yet',
      name: 'noReviewsYet',
      desc: '',
      args: [],
    );
  }

  /// `Be the first to review this product`
  String get beFirstToReview {
    return Intl.message(
      'Be the first to review this product',
      name: 'beFirstToReview',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get seeAllReviews {
    return Intl.message('See all', name: 'seeAllReviews', desc: '', args: []);
  }

  /// `Your review`
  String get yourReview {
    return Intl.message('Your review', name: 'yourReview', desc: '', args: []);
  }

  /// `Change photo`
  String get changePhoto {
    return Intl.message(
      'Change photo',
      name: 'changePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Choose from gallery`
  String get chooseFromGallery {
    return Intl.message(
      'Choose from gallery',
      name: 'chooseFromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Take a photo`
  String get takePhoto {
    return Intl.message('Take a photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Remove photo`
  String get removePhoto {
    return Intl.message(
      'Remove photo',
      name: 'removePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Profile photo updated`
  String get photoUpdated {
    return Intl.message(
      'Profile photo updated',
      name: 'photoUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Profile photo removed`
  String get photoRemoved {
    return Intl.message(
      'Profile photo removed',
      name: 'photoRemoved',
      desc: '',
      args: [],
    );
  }

  /// `Handpicked styles, perfumes & essentials`
  String get discoverSubtitle {
    return Intl.message(
      'Handpicked styles, perfumes & essentials',
      name: 'discoverSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Recommended for you`
  String get recommendedForYou {
    return Intl.message(
      'Recommended for you',
      name: 'recommendedForYou',
      desc: '',
      args: [],
    );
  }

  /// `New arrivals`
  String get newArrivals {
    return Intl.message(
      'New arrivals',
      name: 'newArrivals',
      desc: '',
      args: [],
    );
  }

  /// `On sale`
  String get onSale {
    return Intl.message('On sale', name: 'onSale', desc: '', args: []);
  }

  /// `Good morning!..`
  String get goodMorning {
    return Intl.message(
      'Good morning!..',
      name: 'goodMorning',
      desc: '',
      args: [],
    );
  }

  /// `Good night!..`
  String get goodNight {
    return Intl.message('Good night!..', name: 'goodNight', desc: '', args: []);
  }

  /// `Change language`
  String get changeLanguage {
    return Intl.message(
      'Change language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Dark mode`
  String get darkMode {
    return Intl.message('Dark mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Light mode`
  String get lightMode {
    return Intl.message('Light mode', name: 'lightMode', desc: '', args: []);
  }

  /// `The password is too weak`
  String get weakPassword {
    return Intl.message(
      'The password is too weak',
      name: 'weakPassword',
      desc: '',
      args: [],
    );
  }

  /// `This email is already in use`
  String get emailAlreadyInUse {
    return Intl.message(
      'This email is already in use',
      name: 'emailAlreadyInUse',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong, please try again later`
  String get genericErrorTryLater {
    return Intl.message(
      'Something went wrong, please try again later',
      name: 'genericErrorTryLater',
      desc: '',
      args: [],
    );
  }

  /// `This email doesn't exist`
  String get userNotFound {
    return Intl.message(
      'This email doesn\'t exist',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect email or password`
  String get wrongEmailOrPassword {
    return Intl.message(
      'Incorrect email or password',
      name: 'wrongEmailOrPassword',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email format`
  String get invalidEmail {
    return Intl.message(
      'Invalid email format',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Check your internet connection`
  String get checkInternet {
    return Intl.message(
      'Check your internet connection',
      name: 'checkInternet',
      desc: '',
      args: [],
    );
  }

  /// `This account is already registered`
  String get accountAlreadyRegistered {
    return Intl.message(
      'This account is already registered',
      name: 'accountAlreadyRegistered',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Sort by:`
  String get sortBy {
    return Intl.message('Sort by:', name: 'sortBy', desc: '', args: []);
  }

  /// `Price (low to high)`
  String get priceLowToHigh {
    return Intl.message(
      'Price (low to high)',
      name: 'priceLowToHigh',
      desc: '',
      args: [],
    );
  }

  /// `Price (high to low)`
  String get priceHighToLow {
    return Intl.message(
      'Price (high to low)',
      name: 'priceHighToLow',
      desc: '',
      args: [],
    );
  }

  /// `Alphabetical`
  String get alphabetical {
    return Intl.message(
      'Alphabetical',
      name: 'alphabetical',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `Best selling`
  String get bestSelling {
    return Intl.message(
      'Best selling',
      name: 'bestSelling',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Search for a product, brand or category`
  String get searchHint {
    return Intl.message(
      'Search for a product, brand or category',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get fieldRequired {
    return Intl.message(
      'This field is required',
      name: 'fieldRequired',
      desc: '',
      args: [],
    );
  }

  /// `Verify code`
  String get verifyCode {
    return Intl.message('Verify code', name: 'verifyCode', desc: '', args: []);
  }

  /// `Forgot password`
  String get forgotPassword {
    return Intl.message(
      'Forgot password',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPassword {
    return Intl.message(
      'New password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code we sent to the following email Maxxx@email.com`
  String get enterCodeSentTo {
    return Intl.message(
      'Enter the code we sent to the following email Maxxx@email.com',
      name: 'enterCodeSentTo',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resendCode {
    return Intl.message('Resend code', name: 'resendCode', desc: '', args: []);
  }

  /// `Don't worry, just enter your phone number and we'll send you a verification code.`
  String get forgotPasswordDescription {
    return Intl.message(
      'Don\'t worry, just enter your phone number and we\'ll send you a verification code.',
      name: 'forgotPasswordDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter your mobile number`
  String get enterPhoneNumber {
    return Intl.message(
      'Enter your mobile number',
      name: 'enterPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Create a new password to log in`
  String get createNewPasswordDescription {
    return Intl.message(
      'Create a new password to log in',
      name: 'createNewPasswordDescription',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Confirm password`
  String get confirmPassword {
    return Intl.message(
      'Confirm password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Create new password`
  String get createNewPassword {
    return Intl.message(
      'Create new password',
      name: 'createNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get login {
    return Intl.message('Log in', name: 'login', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgotPasswordQuestion {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPasswordQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get noAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'noAccount',
      desc: '',
      args: [],
    );
  }

  /// `Create an account`
  String get createAccount {
    return Intl.message(
      'Create an account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message('Or', name: 'or', desc: '', args: []);
  }

  /// `Sign in with Google`
  String get signInWithGoogle {
    return Intl.message(
      'Sign in with Google',
      name: 'signInWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Apple`
  String get signInWithApple {
    return Intl.message(
      'Sign in with Apple',
      name: 'signInWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Facebook`
  String get signInWithFacebook {
    return Intl.message(
      'Sign in with Facebook',
      name: 'signInWithFacebook',
      desc: '',
      args: [],
    );
  }

  /// `This feature will be available soon`
  String get featureComingSoon {
    return Intl.message(
      'This feature will be available soon',
      name: 'featureComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `New account`
  String get newAccount {
    return Intl.message('New account', name: 'newAccount', desc: '', args: []);
  }

  /// `Full name`
  String get fullName {
    return Intl.message('Full name', name: 'fullName', desc: '', args: []);
  }

  /// `You must accept the terms and conditions`
  String get mustAcceptTerms {
    return Intl.message(
      'You must accept the terms and conditions',
      name: 'mustAcceptTerms',
      desc: '',
      args: [],
    );
  }

  /// `Create new account`
  String get createNewAccount {
    return Intl.message(
      'Create new account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `By creating an account, you agree to `
  String get termsPrefix {
    return Intl.message(
      'By creating an account, you agree to ',
      name: 'termsPrefix',
      desc: '',
      args: [],
    );
  }

  /// `our Terms `
  String get termsTerms {
    return Intl.message('our Terms ', name: 'termsTerms', desc: '', args: []);
  }

  /// `and Conditions `
  String get termsConditions {
    return Intl.message(
      'and Conditions ',
      name: 'termsConditions',
      desc: '',
      args: [],
    );
  }

  /// `Shipping`
  String get shipping {
    return Intl.message('Shipping', name: 'shipping', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Payment`
  String get payment {
    return Intl.message('Payment', name: 'payment', desc: '', args: []);
  }

  /// `Review`
  String get review {
    return Intl.message('Review', name: 'review', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Products`
  String get products {
    return Intl.message('Products', name: 'products', desc: '', args: []);
  }

  /// `Cart`
  String get shoppingCart {
    return Intl.message('Cart', name: 'shoppingCart', desc: '', args: []);
  }

  /// `My account`
  String get myAccount {
    return Intl.message('My account', name: 'myAccount', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Product removed from favourites`
  String get removedFromFavourites {
    return Intl.message(
      'Product removed from favourites',
      name: 'removedFromFavourites',
      desc: '',
      args: [],
    );
  }

  /// `Product added to favourites`
  String get addedToFavourites {
    return Intl.message(
      'Product added to favourites',
      name: 'addedToFavourites',
      desc: '',
      args: [],
    );
  }

  /// `Product added to cart`
  String get addedToCart {
    return Intl.message(
      'Product added to cart',
      name: 'addedToCart',
      desc: '',
      args: [],
    );
  }

  /// `Product removed from cart`
  String get removedFromCart {
    return Intl.message(
      'Product removed from cart',
      name: 'removedFromCart',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get newLabel {
    return Intl.message('New', name: 'newLabel', desc: '', args: []);
  }

  /// `Earlier`
  String get earlier {
    return Intl.message('Earlier', name: 'earlier', desc: '', args: []);
  }

  /// `Mark all as read`
  String get markAllAsRead {
    return Intl.message(
      'Mark all as read',
      name: 'markAllAsRead',
      desc: '',
      args: [],
    );
  }

  /// `50% off selected items for Eid`
  String get sampleNotification {
    return Intl.message(
      '50% off selected items for Eid',
      name: 'sampleNotification',
      desc: '',
      args: [],
    );
  }

  /// `9 AM`
  String get sampleNotificationTime {
    return Intl.message(
      '9 AM',
      name: 'sampleNotificationTime',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get cart {
    return Intl.message('Cart', name: 'cart', desc: '', args: []);
  }

  /// `You have {count} products in your cart`
  String cartItemsCount(Object count) {
    return Intl.message(
      'You have $count products in your cart',
      name: 'cartItemsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Pay {total}`
  String payTotal(Object total) {
    return Intl.message(
      'Pay $total',
      name: 'payTotal',
      desc: '',
      args: [total],
    );
  }

  /// `Add to cart`
  String get addToCart {
    return Intl.message('Add to cart', name: 'addToCart', desc: '', args: []);
  }

  /// `{weight} kg`
  String weightKg(Object weight) {
    return Intl.message(
      '$weight kg',
      name: 'weightKg',
      desc: '',
      args: [weight],
    );
  }

  /// `Our products`
  String get ourProducts {
    return Intl.message(
      'Our products',
      name: 'ourProducts',
      desc: '',
      args: [],
    );
  }

  /// `About us`
  String get aboutUs {
    return Intl.message('About us', name: 'aboutUs', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Personal information`
  String get personalInformation {
    return Intl.message(
      'Personal information',
      name: 'personalInformation',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get changePassword {
    return Intl.message(
      'Change password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get currentPassword {
    return Intl.message(
      'Current password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPasswordHint {
    return Intl.message(
      'New password',
      name: 'newPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get confirmNewPassword {
    return Intl.message(
      'Confirm new password',
      name: 'confirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `The new password and its confirmation don't match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'The new password and its confirmation don\'t match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `The current password is incorrect`
  String get currentPasswordIncorrect {
    return Intl.message(
      'The current password is incorrect',
      name: 'currentPasswordIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `No changes were made`
  String get noChangesMade {
    return Intl.message(
      'No changes were made',
      name: 'noChangesMade',
      desc: '',
      args: [],
    );
  }

  /// `Changes saved successfully`
  String get changesSaved {
    return Intl.message(
      'Changes saved successfully',
      name: 'changesSaved',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get saveChanges {
    return Intl.message(
      'Save changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `My orders`
  String get myOrders {
    return Intl.message('My orders', name: 'myOrders', desc: '', args: []);
  }

  /// `Payments`
  String get payments {
    return Intl.message('Payments', name: 'payments', desc: '', args: []);
  }

  /// `Favourites`
  String get favourites {
    return Intl.message('Favourites', name: 'favourites', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Mode`
  String get mode {
    return Intl.message('Mode', name: 'mode', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `Help`
  String get help {
    return Intl.message('Help', name: 'help', desc: '', args: []);
  }

  /// `Log out`
  String get logout {
    return Intl.message('Log out', name: 'logout', desc: '', args: []);
  }

  /// `Order No: {number}#`
  String orderNumber(Object number) {
    return Intl.message(
      'Order No: $number#',
      name: 'orderNumber',
      desc: '',
      args: [number],
    );
  }

  /// `Ordered on: {date}`
  String orderedOn(Object date) {
    return Intl.message(
      'Ordered on: $date',
      name: 'orderedOn',
      desc: '',
      args: [date],
    );
  }

  /// `Number of orders: `
  String get numberOfOrders {
    return Intl.message(
      'Number of orders: ',
      name: 'numberOfOrders',
      desc: '',
      args: [],
    );
  }

  /// `Track order`
  String get trackOrder {
    return Intl.message('Track order', name: 'trackOrder', desc: '', args: []);
  }

  /// `Order accepted`
  String get orderAccepted {
    return Intl.message(
      'Order accepted',
      name: 'orderAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Order shipped`
  String get orderShipped {
    return Intl.message(
      'Order shipped',
      name: 'orderShipped',
      desc: '',
      args: [],
    );
  }

  /// `Out for delivery`
  String get outForDelivery {
    return Intl.message(
      'Out for delivery',
      name: 'outForDelivery',
      desc: '',
      args: [],
    );
  }

  /// `Delivered`
  String get delivered {
    return Intl.message('Delivered', name: 'delivered', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `+ Add new payment method`
  String get addNewPaymentMethod {
    return Intl.message(
      '+ Add new payment method',
      name: 'addNewPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Add new card`
  String get addNewCard {
    return Intl.message('Add new card', name: 'addNewCard', desc: '', args: []);
  }

  /// `Cardholder name`
  String get cardHolderName {
    return Intl.message(
      'Cardholder name',
      name: 'cardHolderName',
      desc: '',
      args: [],
    );
  }

  /// `Card number`
  String get cardNumber {
    return Intl.message('Card number', name: 'cardNumber', desc: '', args: []);
  }

  /// `Expiry date`
  String get expiryDate {
    return Intl.message('Expiry date', name: 'expiryDate', desc: '', args: []);
  }

  /// `Make card default`
  String get makeCardDefault {
    return Intl.message(
      'Make card default',
      name: 'makeCardDefault',
      desc: '',
      args: [],
    );
  }

  /// `Review added successfully`
  String get reviewAddedSuccessfully {
    return Intl.message(
      'Review added successfully',
      name: 'reviewAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Please write your comment`
  String get pleaseWriteComment {
    return Intl.message(
      'Please write your comment',
      name: 'pleaseWriteComment',
      desc: '',
      args: [],
    );
  }

  /// `Write a review..`
  String get writeReviewHint {
    return Intl.message(
      'Write a review..',
      name: 'writeReviewHint',
      desc: '',
      args: [],
    );
  }

  /// `{count} reviews`
  String reviewsCount(Object count) {
    return Intl.message(
      '$count reviews',
      name: 'reviewsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Summary`
  String get summary {
    return Intl.message('Summary', name: 'summary', desc: '', args: []);
  }

  /// `Recommended`
  String get recommended {
    return Intl.message('Recommended', name: 'recommended', desc: '', args: []);
  }

  /// `No search results`
  String get noSearchResults {
    return Intl.message(
      'No search results',
      name: 'noSearchResults',
      desc: '',
      args: [],
    );
  }

  /// `Sorry... this information isn't available right now`
  String get infoNotAvailable {
    return Intl.message(
      'Sorry... this information isn\'t available right now',
      name: 'infoNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Start now`
  String get startNow {
    return Intl.message('Start now', name: 'startNow', desc: '', args: []);
  }

  /// `Discover a unique shopping experience with Mawlana. Explore our wide collection of Arabian Islamic wear and get the best offers and high quality.`
  String get onBoardingDescription1 {
    return Intl.message(
      'Discover a unique shopping experience with Mawlana. Explore our wide collection of Arabian Islamic wear and get the best offers and high quality.',
      name: 'onBoardingDescription1',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to`
  String get welcomeTo {
    return Intl.message('Welcome to', name: 'welcomeTo', desc: '', args: []);
  }

  /// `We bring you carefully selected pieces. See the details, photos and ratings to make sure you choose the perfect outfit.`
  String get onBoardingDescription2 {
    return Intl.message(
      'We bring you carefully selected pieces. See the details, photos and ratings to make sure you choose the perfect outfit.',
      name: 'onBoardingDescription2',
      desc: '',
      args: [],
    );
  }

  /// `Search and shop`
  String get searchAndShop {
    return Intl.message(
      'Search and shop',
      name: 'searchAndShop',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `{count} months`
  String monthsCount(Object count) {
    return Intl.message(
      '$count months',
      name: 'monthsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Expiry`
  String get expiry {
    return Intl.message('Expiry', name: 'expiry', desc: '', args: []);
  }

  /// `Manufactured`
  String get manufactured {
    return Intl.message(
      'Manufactured',
      name: 'manufactured',
      desc: '',
      args: [],
    );
  }

  /// `Organic`
  String get organic {
    return Intl.message('Organic', name: 'organic', desc: '', args: []);
  }

  /// `Industrial`
  String get industrial {
    return Intl.message('Industrial', name: 'industrial', desc: '', args: []);
  }

  /// `{count} grams`
  String gramsCount(Object count) {
    return Intl.message(
      '$count grams',
      name: 'gramsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Weight`
  String get weight {
    return Intl.message('Weight', name: 'weight', desc: '', args: []);
  }

  /// `Rating`
  String get rating {
    return Intl.message('Rating', name: 'rating', desc: '', args: []);
  }

  /// `Available quantity`
  String get availableQuantity {
    return Intl.message(
      'Available quantity',
      name: 'availableQuantity',
      desc: '',
      args: [],
    );
  }

  /// `{count} pieces`
  String piecesCount(Object count) {
    return Intl.message(
      '$count pieces',
      name: 'piecesCount',
      desc: '',
      args: [count],
    );
  }

  /// `Last modified`
  String get lastModified {
    return Intl.message(
      'Last modified',
      name: 'lastModified',
      desc: '',
      args: [],
    );
  }

  /// `By: `
  String get by {
    return Intl.message('By: ', name: 'by', desc: '', args: []);
  }

  /// `Date: `
  String get date {
    return Intl.message('Date: ', name: 'date', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'ms'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
