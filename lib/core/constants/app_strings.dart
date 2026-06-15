/// Toàn bộ chuỗi UI tiếng Việt — tập trung một chỗ để dễ sửa copy.
abstract final class AppStrings {
  // Chung
  static const appName = 'Online Travel';
  static const retry = 'Thử lại';
  static const cancel = 'Hủy';
  static const confirm = 'Xác nhận';
  static const seeAll = 'Xem tất cả';
  static const loading = 'Đang tải...';
  static const errorGeneric = 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  static const emptyGeneric = 'Chưa có dữ liệu.';
  static const currencySuffix = '₫';

  // Bottom navigation
  static const navHome = 'Trang chủ';
  static const navSearch = 'Tìm kiếm';
  static const navEstimator = 'Chi phí';
  static const navProfile = 'Cá nhân';

  // Trang chủ
  static const homeFeatured = 'Điểm đến nổi bật';
  static const homeBySeason = 'Gợi ý theo mùa';
  static const homeAllDestinations = 'Tất cả điểm đến';
  static const homeGreeting = 'Bạn muốn đi đâu?';
  static const homeSubtitle = 'Xem trước điểm đến trước khi quyết định';

  // Tìm kiếm + lọc
  static const searchHint = 'Tìm điểm đến, tỉnh thành...';
  static const searchNoResults = 'Không tìm thấy điểm đến phù hợp.';
  static const filterTitle = 'Bộ lọc';
  static const filterSeason = 'Mùa du lịch';
  static const filterGuests = 'Số khách';
  static const filterPrice = 'Khoảng giá (₫/người/ngày)';
  static const filterApply = 'Áp dụng';
  static const filterReset = 'Đặt lại';

  // Chi tiết điểm đến
  static const tabOverview = 'Tổng quan';
  static const tabServices = 'Dịch vụ';
  static const tabMedia = 'Hình ảnh';
  static const tabReviews = 'Đánh giá';
  static const overviewIntro = 'Giới thiệu';
  static const overviewRoute = 'Lộ trình di chuyển';
  static const overviewSeasons = 'Mùa phù hợp';
  static const overviewMaxGuests = 'Nhóm tối đa';
  static const overviewAvgPrice = 'Chi phí trung bình';
  static const perPersonPerDay = '/người/ngày';
  static const guestsUnit = 'khách';
  static const estimateCostCta = 'Ước tính chi phí chuyến đi';

  // Dịch vụ
  static const servicesEmpty = 'Chưa có dịch vụ nào tại điểm đến này.';
  static const serviceContact = 'Liên hệ';
  static const serviceAddress = 'Địa chỉ';
  static const serviceAmenities = 'Tiện ích';
  static const servicePrice = 'Giá tham khảo';

  // Media
  static const mediaEmpty = 'Chưa có hình ảnh/video.';
  static const mediaLive = 'LIVE';
  static const mediaVideo = 'Video';
  static const mediaPhotos = 'Ảnh';
  static const mediaWatchLive = 'Xem trực tiếp';

  // Đánh giá
  static const reviewsTitle = 'Đánh giá';
  static const reviewsEmpty = 'Chưa có đánh giá nào. Hãy là người đầu tiên!';
  static const reviewsWrite = 'Viết đánh giá';
  static const reviewsYourRating = 'Chấm điểm của bạn';
  static const reviewsCommentHint = 'Chia sẻ trải nghiệm của bạn...';
  static const reviewsSubmit = 'Gửi đánh giá';
  static const reviewsEditNote =
      'Bạn đã đánh giá điểm đến này — chỉnh sửa sẽ không nhận thêm xu.';
  static const reviewsCommentRequired = 'Vui lòng nhập nội dung đánh giá.';
  static const reviewsRatingRequired = 'Vui lòng chấm điểm (1-5 sao).';
  static String reviewsThanks(int coins) =>
      'Cảm ơn bạn! +$coins xu đã được cộng vào tài khoản.';
  static const reviewsUpdated = 'Đã cập nhật đánh giá của bạn.';

  // Đăng nhập / đăng ký
  static const loginTitle = 'Đăng nhập';
  static const registerTitle = 'Đăng ký';
  static const email = 'Email';
  static const password = 'Mật khẩu';
  static const displayName = 'Tên hiển thị';
  static const loginCta = 'Đăng nhập';
  static const registerCta = 'Tạo tài khoản';
  static const noAccount = 'Chưa có tài khoản? Đăng ký';
  static const haveAccount = 'Đã có tài khoản? Đăng nhập';
  static const logout = 'Đăng xuất';
  static const emailInvalid = 'Email không hợp lệ.';
  static const passwordTooShort = 'Mật khẩu tối thiểu 6 ký tự.';
  static const nameRequired = 'Vui lòng nhập tên hiển thị.';
  static const loginFailed = 'Email hoặc mật khẩu không đúng.';
  static const emailTaken = 'Email đã được đăng ký.';
  static String signupBonusMsg(int coins) =>
      'Chào mừng! Bạn được tặng $coins xu.';
  static const loginRequired = 'Vui lòng đăng nhập để tiếp tục.';

  // Cá nhân
  static const profileTitle = 'Cá nhân';
  static const coinBalance = 'Số dư xu';
  static const coinUnit = 'xu';
  static const myReviews = 'Đánh giá của tôi';
  static const coinHistory = 'Lịch sử xu';
  static const coinHistoryEmpty = 'Chưa có giao dịch xu nào.';
  static const myReviewsEmpty = 'Bạn chưa đánh giá điểm đến nào.';
  static const guest = 'Khách';

  // Ước tính chi phí
  static const estimatorTitle = 'Ước tính chi phí';
  static const estimatorDestination = 'Điểm đến';
  static const estimatorDeparture = 'Khởi hành từ';
  static const estimatorTransport = 'Phương tiện';
  static const estimatorGuests = 'Số khách';
  static const estimatorDays = 'Số ngày';
  static const estimatorCalculate = 'Tính chi phí';
  static const estimatorResultTitle = 'Chi phí dự kiến';
  static const estimatorTransportCost = 'Di chuyển (khứ hồi)';
  static const estimatorHotelCost = 'Khách sạn';
  static const estimatorFoodCost = 'Ăn uống';
  static const estimatorFunCost = 'Vui chơi';
  static const estimatorTotal = 'Tổng cộng';
  static const estimatorPerPerson = 'Bình quân mỗi người';
  static const estimatorViewDestination = 'Xem điểm đến';
  static const estimatorPlaneUnavailable =
      'Máy bay chỉ khả dụng cho quãng đường từ 500km.';
  static const estimatorNote =
      'Chi phí chỉ mang tính tham khảo, dựa trên đơn giá trung bình.';

  // Splash
  static const splashTagline = 'Xem trước điểm đến — chọn đúng nơi để đi';
}
