//
//  GameScene.m
//  projbase-playground
//
//  Created by Christian Gann on 2024/4/30.
//
#import <Cocoa/Cocoa.h>

#import "GameScene.h"
#import "Projbase.h"

@implementation GameScene {
  SKShapeNode *_spinnyNode;
  SKLabelNode *_label;
  
  SKSpriteNode* _nodeBack;
  SKSpriteNode* _nodeCmake4c;
  SKSpriteNode* _nodeMake4c;
  SKSpriteNode* _nodeCmake4cpp;
  SKSpriteNode* _nodeMake4cpp;
  SKSpriteNode* _nodeCppAtQt;
  SKSpriteNode* _nodeMake4objc;
  SKSpriteNode* _nodeRust;
  SKSpriteNode* _nodeJsAtGuxForDesktop;
  SKSpriteNode* _nodeJsAtGuxForWechat;
  
  NSTextField* _textAppName;
  
  NSTextField* _textChnName;
  
  NSTextField* _textNamespace;
  
  NSTextField* _textLicense;
  
  NSTextField* _textOutput;
}

- (void)didMoveToView:(SKView *)view {
  // Get label node from scene and store it for use later
  _label = (SKLabelNode *)[self childNodeWithName:@"//helloLabel"];
  
  NSFont* font = [NSFont systemFontOfSize:20.0];
  
  int formX = 0;
  int formY = SCENE_HEIGHT / 2 - SPACE_WIDTH * 2 - 8;
  
  int formViewX = formX + 720;
  int formViewY = SCENE_HEIGHT - 48;
  
  SKLabelNode* label = [SKLabelNode labelNodeWithText:@"应用程序名称："];
  label.position = CGPointMake(formX, formY);
  label.fontSize = 20;
  [self addChild:label];
  
  _textAppName = [[NSTextField alloc] initWithFrame:CGRectMake(formViewX, formViewY, INPUT_WIDTH, INPUT_HEIGHT)];
  _textAppName.backgroundColor = [NSColor whiteColor];
  _textAppName.font = font;
  _textAppName.stringValue = @"hello";
  [_textAppName setMaximumNumberOfLines:1];
  [_textAppName setLineBreakMode:NSLineBreakByTruncatingTail];
  [self.view addSubview:_textAppName];
  
  formY -= INPUT_HEIGHT + SPACE_WIDTH;
  formViewY -= INPUT_HEIGHT + SPACE_WIDTH;
  
  label = [SKLabelNode labelNodeWithText:@"程序中文名称："];
  label.position = CGPointMake(formX, formY);
  label.fontSize = 20;
  [self addChild:label];
  
  _textChnName = [[NSTextField alloc] initWithFrame:CGRectMake(formViewX, formViewY, INPUT_WIDTH, INPUT_HEIGHT)];
  _textChnName.backgroundColor = [NSColor whiteColor];
  _textChnName.font = font;
  _textChnName.stringValue = @"您好";
  [_textChnName setMaximumNumberOfLines:1];
  [_textChnName setLineBreakMode:NSLineBreakByTruncatingTail];
  [self.view addSubview:_textChnName];
  
  formY -= INPUT_HEIGHT + SPACE_WIDTH;
  formViewY -= INPUT_HEIGHT + SPACE_WIDTH;
  
  label = [SKLabelNode labelNodeWithText:@"代码命名空间："];
  label.position = CGPointMake(formX, formY);
  label.fontSize = 20;
  [self addChild:label];
  
  _textNamespace = [[NSTextField alloc] initWithFrame:CGRectMake(formViewX, formViewY, INPUT_WIDTH, INPUT_HEIGHT)];
  _textNamespace.backgroundColor = [NSColor whiteColor];
  _textNamespace.font = font;
  _textNamespace.stringValue = @"hello";
  [_textNamespace setMaximumNumberOfLines:1];
  [_textNamespace setLineBreakMode:NSLineBreakByTruncatingTail];

  [self.view addSubview:_textNamespace];
  
  formY -= INPUT_HEIGHT + SPACE_WIDTH;
  formViewY -= INPUT_HEIGHT + SPACE_WIDTH;
  
  label = [SKLabelNode labelNodeWithText:@"授权文件路径："];
  label.position = CGPointMake(formX, formY);
  label.fontSize = 20;
  [self addChild:label];
  
  _textLicense = [[NSTextField alloc] initWithFrame:CGRectMake(formViewX, formViewY, INPUT_WIDTH, INPUT_HEIGHT)];
  _textLicense.backgroundColor = [NSColor whiteColor];
  _textLicense.font = font;
  _textLicense.stringValue = @"/Users/christian/LICENSE";
  [_textLicense setMaximumNumberOfLines:1];
  [_textLicense setLineBreakMode:NSLineBreakByTruncatingTail];
  [self.view addSubview:_textLicense];
  
  formY -= INPUT_HEIGHT + SPACE_WIDTH;
  formViewY -= INPUT_HEIGHT + SPACE_WIDTH;
  
  label = [SKLabelNode labelNodeWithText:@"输出目录路径："];
  label.position = CGPointMake(formX, formY);
  label.fontSize = 20;
  [self addChild:label];
  
  _textOutput = [[NSTextField alloc] initWithFrame:CGRectMake(formViewX, formViewY, INPUT_WIDTH, INPUT_HEIGHT)];
  _textOutput.backgroundColor = [NSColor whiteColor];
  _textOutput.font = font;
  _textOutput.stringValue = @"/Users/christian/Downloads";
  [_textOutput setMaximumNumberOfLines:1];
  [_textOutput setLineBreakMode:NSLineBreakByTruncatingTail];
  [_textOutput registerForDraggedTypes:@[NSPasteboardTypeString]];
  [self.view addSubview:_textOutput];
  
  _label.alpha = 0.0;
  [_label runAction:[SKAction fadeInWithDuration:2.0]];
  
  CGFloat w = (self.size.width + self.size.height) * 0.05;
  
  // Create shape node to use during mouse interaction
  _spinnyNode = [SKShapeNode shapeNodeWithRectOfSize:CGSizeMake(w, w) cornerRadius:w * 0.3];
  _spinnyNode.lineWidth = 2.5;
  
  [_spinnyNode runAction:[SKAction repeatActionForever:[SKAction rotateByAngle:M_PI duration:1]]];
  [_spinnyNode runAction:[SKAction sequence:@[
                                              [SKAction waitForDuration:0.5],
                                              [SKAction fadeOutWithDuration:0.5],
                                              [SKAction removeFromParent],
                                              ]]];
  
  int x = -(SCENE_WIDTH - ICON_WIDTH) / 2 + SPACE_WIDTH;
  int y = (SCENE_HEIGHT - ICON_HEIGHT) / 2 - SPACE_WIDTH;
  
  SKTexture* texture = [SKTexture textureWithImageNamed:@"Image.Back"];
  _nodeBack = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeBack.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeBack.position = CGPointMake(x, y);
//  [self addChild:_nodeBack];
//  
//  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.C%Make"];
  _nodeMake4c = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeMake4c.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeMake4c.position = CGPointMake(x, y);
  [self addChild:_nodeMake4c];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.C%CMake"];
  _nodeCmake4c = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeCmake4c.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeCmake4c.position = CGPointMake(x, y);
  [self addChild:_nodeCmake4c];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.CPP%Make"];
  _nodeMake4cpp = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeMake4cpp.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeMake4cpp.position = CGPointMake(x, y);
  [self addChild:_nodeMake4cpp];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.CPP%CMake"];
  _nodeCmake4cpp = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeCmake4cpp.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeCmake4cpp.position = CGPointMake(x, y);
  [self addChild:_nodeCmake4cpp];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.CPP@Qt"];
  _nodeCppAtQt = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeCppAtQt.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeCppAtQt.position = CGPointMake(x, y);
  [self addChild:_nodeCppAtQt];
  
  x = -(SCENE_WIDTH - ICON_WIDTH) / 2 + SPACE_WIDTH;
  y = (SCENE_HEIGHT - ICON_HEIGHT) / 2 - SPACE_WIDTH * 2  - ICON_HEIGHT;
  
  texture = [SKTexture textureWithImageNamed:@"Image.Objc%Make"];
  _nodeMake4objc = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeMake4objc.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  _nodeMake4objc.position = CGPointMake(x, y);
  [self addChild:_nodeMake4objc];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.Rust"];
  _nodeRust = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeRust.position = CGPointMake(x, y);
  _nodeRust.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  [self addChild:_nodeRust];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.JavaScript@GUX#Desktop"];
  _nodeJsAtGuxForDesktop = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeJsAtGuxForDesktop.position = CGPointMake(x, y);
  _nodeJsAtGuxForDesktop.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  [self addChild:_nodeJsAtGuxForDesktop];
  
  x += ICON_WIDTH + SPACE_WIDTH;
  
  texture = [SKTexture textureWithImageNamed:@"Image.JavaScript@GUX#Wechat"];
  _nodeJsAtGuxForWechat = [SKSpriteNode spriteNodeWithTexture:texture];
  _nodeJsAtGuxForWechat.position = CGPointMake(x, y);
  _nodeJsAtGuxForWechat.size = CGSizeMake(ICON_WIDTH, ICON_HEIGHT);
  [self addChild:_nodeJsAtGuxForWechat];
}


- (void)touchDownAtPoint:(CGPoint)pos {
  SKShapeNode *n = [_spinnyNode copy];
  n.position = pos;
  n.strokeColor = [SKColor greenColor];
  [self addChild:n];
  
  if ([self isClickedInNode:_nodeMake4c atPos:pos]) {
    [self generateProject:_textAppName.stringValue
             andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"c%make"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeCmake4c atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"c%cmake"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeMake4cpp atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"cpp%make"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeCmake4cpp atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"cpp%cmake"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeCppAtQt atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"cpp@qt"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeMake4objc atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"objc%make"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeRust atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"rust"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeJsAtGuxForDesktop atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"javascript@gux#desktop"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  } else if ([self isClickedInNode:_nodeJsAtGuxForWechat atPos:pos]) {
    [self generateProject:_textAppName.stringValue
                 andTitle:_textChnName.stringValue
             andNamespace:_textNamespace.stringValue
             withTemplate:@"javascript@gux#wechat"
              withLicense:_textLicense.stringValue
           underDirectory:_textOutput.stringValue];
  }
}

- (void)touchMovedToPoint:(CGPoint)pos {
    SKShapeNode *n = [_spinnyNode copy];
    n.position = pos;
    n.strokeColor = [SKColor blueColor];
    [self addChild:n];
}

- (void)touchUpAtPoint:(CGPoint)pos {
  SKShapeNode *n = [_spinnyNode copy];
  n.position = pos;
  n.strokeColor = [SKColor redColor];
  [self addChild:n];
}

- (void)keyDown:(NSEvent *)theEvent {
    switch (theEvent.keyCode) {
        case 0x31 /* SPACE */:
            // Run 'Pulse' action from 'Actions.sks'
            [_label runAction:[SKAction actionNamed:@"Pulse"] withKey:@"fadeInOut"];
            break;
            
        default:
            NSLog(@"keyDown:'%@' keyCode: 0x%02X", theEvent.characters, theEvent.keyCode);
            break;
    }
}

- (void)mouseDown:(NSEvent *)theEvent {
    [self touchDownAtPoint:[theEvent locationInNode:self]];
}
- (void)mouseDragged:(NSEvent *)theEvent {
    [self touchMovedToPoint:[theEvent locationInNode:self]];
}
- (void)mouseUp:(NSEvent *)theEvent {
    [self touchUpAtPoint:[theEvent locationInNode:self]];
}


-(void)update:(CFTimeInterval)currentTime {
    // Called before each frame is rendered
}

-(void)generateProject:(NSString*)name
              andTitle:(NSString*)title
          andNamespace:(NSString*)namespace
          withTemplate:(NSString*)template
           withLicense:(NSString*)license
        underDirectory:(NSString*)output {
  // Create an NSTask instance
  NSTask* task = [[NSTask alloc] init];
  
  // Set the launch path of the executable
  [task setLaunchPath:@"/Library/Java/JavaVirtualMachines/jdk1.8.0_212.jdk/Contents/Home/bin/java"];
  
  NSString* templateRoot;
  if ([template isEqualToString:@"c%cmake"]) {
    templateRoot = @"/Volumes/EXPORT/local/works/doublegsoft.io/projbase/03.Development/projbase-data/c/c-console@gfc-1.x";
  } else if ([template isEqualToString:@"cpp%cmake"]) {
    templateRoot = @"/Volumes/EXPORT/local/works/doublegsoft.io/projbase/03.Development/projbase-data/cpp/cpp-console@gfc-1.x";
  } else if ([template isEqualToString:@"rust"]) {
    templateRoot = @"/Volumes/EXPORT/local/works/doublegsoft.io/projbase/03.Development/projbase-data/rust/rust@gfc#cli-1.x";
  } else if ([template isEqualToString:@"javascript@gux#desktop"]) {
    templateRoot = @"/Volumes/EXPORT/local/works/doublegsoft.io/projbase/03.Development/projbase-data/javascript/javascript-desktop@gux-1.x";
  } else if ([template isEqualToString:@"javascript@gux#wechat"]) {
    templateRoot = @"/Volumes/EXPORT/local/works/doublegsoft.io/projbase/03.Development/projbase-data/javascript/javascript-miniprogram@gux#wechat-1.x";
  } else {
    return;
  }
  
  NSString* globals = [NSString stringWithFormat:@"\{\
    \"application\":\"%@\",\
    \"applicationTitle\":\"%@\",\
    \"namespace\":\"%@\",\
    \"artifact\":\"%@\",\
    \"version\":\"1.0.0\",\
    \"description\":\"\",\
    \"naming\":\"com.doublegsoft.jcommons.programming.javascript.JavaScriptConventions\",\
    \"globalNamingConvention\":\"com.doublegsoft.jcommons.programming.javascript.JavaScriptNamingConvention\",\
    \"language\":\"javascript\",\
    \"imports\":\
    [],\
    \"dependencies\":\
    []\
    }", name, title, namespace, name];
  // Set any arguments to be passed to the executable
  [task setArguments:@[
    @"-jar", @"/Volumes/EXPORT/local/works/doublegsoft.org/protosys/03.Development/protosys-plugin-projbase/target/protosys-plugin-projbase-4.5-shaded.jar",
    @"--template-root", templateRoot,
    @"--license", license,
    @"--output-root", [NSString stringWithFormat:@"%@/%@", output, name],
    @"--globals", globals
  ]];
  
  // Create a pipe for capturing the standard output
  NSPipe* pipe = [NSPipe pipe];
  [task setStandardOutput:pipe];
  
  // Launch the task
  [task launch];
  
  // Read the standard output from the pipe
  NSFileHandle* file = [pipe fileHandleForReading];
  NSData* data = [file readDataToEndOfFile];
  NSString* result = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
  
  // Print the output
  NSLog(@"Output: %@", result);
}

-(BOOL)isClickedInNode:(SKSpriteNode*)node atPos:(CGPoint)pos {
  return pos.x >= node.frame.origin.x &&
         pos.x <= node.frame.origin.x + ICON_WIDTH &&
         pos.y >= node.frame.origin.y &&
         pos.y <= node.frame.origin.y + ICON_HEIGHT;
}

@end
