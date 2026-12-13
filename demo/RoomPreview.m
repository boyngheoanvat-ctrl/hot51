#import "RoomPreview.h"

@interface RPPreviewController : UIViewController
@property(nonatomic, strong) UILabel *rooms;
@end

@implementation RPPreviewController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Room Preview Demo";
    self.view.backgroundColor = UIColor.systemBackgroundColor;
    UILabel *notice = [UILabel new];
    notice.text = @"Sample rooms only — local UI demonstration";
    notice.numberOfLines = 0;
    UISwitch *toggle = [UISwitch new];
    toggle.accessibilityLabel = @"Show all sample rooms";
    [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
    UILabel *caption = [UILabel new];
    caption.text = @"Show all sample rooms";
    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[caption, toggle]];
    row.axis = UILayoutConstraintAxisHorizontal;
    row.alignment = UIStackViewAlignmentCenter;
    row.spacing = 12;
    self.rooms = [UILabel new];
    self.rooms.numberOfLines = 0;
    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[notice, row, self.rooms]];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 20;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:stack];
    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [stack.leadingAnchor constraintEqualToAnchor:safe.leadingAnchor constant:20],
        [stack.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor constant:-20],
        [stack.topAnchor constraintEqualToAnchor:safe.topAnchor constant:24]
    ]];
    [self toggleChanged:toggle];
}
- (void)toggleChanged:(UISwitch *)sender {
    self.rooms.text = sender.isOn ? @"Sample A\nSample B\nSample C" : @"Sample A";
}
@end

UIViewController *RoomPreviewCreateController(void) {
    return [RPPreviewController new];
}
