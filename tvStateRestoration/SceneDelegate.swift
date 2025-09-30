//
//  SceneDelegate.swift
//  tvStateRestoration
//
//  Created by Thomas Heß on 29.09.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        print(#function, session.stateRestorationActivity?.description ?? "no stateRestorationActivity")
        if let text = session.stateRestorationActivity?.userInfo?["text"] as? String {
            window?.rootViewController?.loadViewIfNeeded()
            (window?.rootViewController as? ViewController)?.label.text = text
        }
    }

    func stateRestorationActivity(for scene: UIScene) -> NSUserActivity? {
        guard let text = (window?.rootViewController as? ViewController)?.label.text else {
            return nil
        }
        let userActivity = NSUserActivity(activityType: "state")
        userActivity.addUserInfoEntries(from: ["text": text])
        print(#function, userActivity)
        return userActivity
    }
}
