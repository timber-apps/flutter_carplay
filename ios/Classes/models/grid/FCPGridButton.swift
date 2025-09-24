//
//  FCPGridButton.swift
//  flutter_carplay
//
//  Created by Oğuzhan Atalay on 21.08.2021.
//

import CarPlay

@available(iOS 14.0, *)
class FCPGridButton {
  private(set) var _super: CPGridButton?
  private(set) var elementId: String
  private var titleVariants: [String]
  private var image: String
  private var placeholder: String?
  
  init(obj: [String : Any]) {
    self.elementId = obj["_elementId"] as! String
    self.titleVariants = obj["titleVariants"] as! [String]
    self.image = obj["image"] as! String
    self.placeholder = obj["placeholder"] as? String
  }
  
  var get: CPGridButton {
    let image = UIImage.from(correctSource: self.image)
      ?? UIImage.from(correctSource: self.placeholder)
      ?? UIImage(systemName: "questionmark")!
    let gridButton = CPGridButton.init(titleVariants: self.titleVariants,
                                       image: image,
                                       handler: { _ in
      DispatchQueue.main.async {
        FCPStreamHandlerPlugin.sendEvent(type: FCPChannelTypes.onGridButtonPressed,
                                         data: ["elementId": self.elementId])
      }
    })
    gridButton.isEnabled = true
    self._super = gridButton
    return gridButton
  }
}
