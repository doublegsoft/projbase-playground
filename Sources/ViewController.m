//
//  ViewController.m
//  projbase-playground
//
//  Created by Christian Gann on 2024/4/30.
//

#import "ViewController.h"
#import "GameScene.h"

@implementation ViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  // Load the SKScene from 'GameScene.sks'
  GameScene *scene = (GameScene *)[SKScene nodeWithFileNamed:@"GameScene"];
  
  // Set the scale mode to scale to fit the window
  scene.scaleMode = SKSceneScaleModeAspectFill;
  
  self.skView.frame = CGRectMake(0, 0, 1280, 659);
  
  // Present the scene
  [self.skView presentScene:scene];
  
  self.skView.showsFPS = YES;
  self.skView.showsNodeCount = YES;
}

@end
