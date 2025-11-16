//
//  DeliveryLimits.swift
//  LoopKit
//
//  Created by Rick Pasetto on 7/15/20.
//  Copyright © 2020 LoopKit Authors. All rights reserved.
//

import HealthKit

public struct DeliveryLimits: Equatable {
    public enum Setting: Equatable {
        case maximumBasalRate
        case maximumBolus
        case maximumAutomaticBolusIOB
    }

    private var settings: [Setting: HKQuantity]

    public init(maximumBasalRate: HKQuantity?, maximumBolus: HKQuantity?, maximumAutomaticBolusIOB: HKQuantity? = nil) {
        settings = [:]
        settings[.maximumBasalRate] = maximumBasalRate
        settings[.maximumBolus] = maximumBolus
        settings[.maximumAutomaticBolusIOB] = maximumAutomaticBolusIOB
    }

    public var maximumBasalRate: HKQuantity? {
        get { settings[.maximumBasalRate] }
        set { settings[.maximumBasalRate] = newValue }
    }

    public var maximumBolus: HKQuantity? {
        get { settings[.maximumBolus] }
        set { settings[.maximumBolus] = newValue }
    }

    public var maximumAutomaticBolusIOB: HKQuantity? {
        get { settings[.maximumAutomaticBolusIOB] }
        set { settings[.maximumAutomaticBolusIOB] = newValue }
    }
}

public extension DeliveryLimits.Setting {
    // The following comes from https://tidepool.atlassian.net/browse/IFU-24
    var title: String {
        switch self {
        case .maximumBasalRate:
            return LocalizedString("Maximum Basal Rate", comment: "Title text for maximum basal rate configuration")
        case .maximumBolus:
            return LocalizedString("Maximum Bolus", comment: "Title text for maximum bolus configuration")
        case .maximumAutomaticBolusIOB:
            return LocalizedString("Maximum IOB for Automatic Boluses", comment: "Title text for maximum IOB for automatic boluses configuration")
        }
    }
    
    func localizedDescriptiveText(appName: String) -> String {
        switch self {
        case .maximumBasalRate:
            return String(format: LocalizedString("Maximum Basal Rate is the highest temporary basal rate %1$@ is allowed to set.", comment: "Descriptive text for maximum basal rate (1: app name)"), appName)
        case .maximumBolus:
            return LocalizedString("Maximum Bolus is the highest bolus amount you can deliver at one time to cover carbs or bring down high glucose.", comment: "Descriptive text for maximum bolus")
        case .maximumAutomaticBolusIOB:
            return LocalizedString("Maximum IOB for Automatic Boluses is the maximum insulin on board allowed when automatic boluses are delivered. If not set, it defaults to 2x your maximum bolus.", comment: "Descriptive text for maximum IOB for automatic boluses")
        }
    }
}

