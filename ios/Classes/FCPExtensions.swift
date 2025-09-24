//
//  FCPExtensions.swift
//  flutter_carplay
//
//  Created by Oğuzhan Atalay on 21.08.2021.
//

extension UIImage {
  convenience init?(withURL url: URL) throws {
    let imageData = try Data(contentsOf: url)
    self.init(data: imageData)
  }

  @available(iOS 14.0, *)
  static func from(correctSource name: String?) -> UIImage? {
    guard let name = name else {
      return nil
    }
    if (name.starts(with: "http")) {
      return from(url: name)
    } else if (name.starts(with: "file://")) {
      return from(file: name)
    }
    return from(flutterAsset: name)
  }
    
  @available(iOS 14.0, *)
  static func from(flutterAsset name: String) -> UIImage? {
    let key: String? = SwiftFlutterCarplayPlugin.registrar?.lookupKey(forAsset: name)
    let image: UIImage? = UIImage(imageLiteralResourceName: key!)
    return image
  }

  @available(iOS 14.0, *)
  static func from(file path: String) -> UIImage? {
    let cleanPath = path.replacingOccurrences(of: "file://", with: "")
    let image: UIImage? = UIImage(contentsOfFile: cleanPath)
    return image
  }

  @available(iOS 14.0, *)
  static func from(url: String) -> UIImage? {
    let url = URL(string: url)
    let data = try? Data(contentsOf: url!)
    guard let data = data else {
      return nil
    }
    return UIImage(data: data)
  }

  func resizeImageTo(size: CGSize) -> UIImage? {
    UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
    self.draw(in: CGRect(origin: CGPoint.zero, size: size))
    let newImage = UIGraphicsGetImageFromCurrentImageContext()!
    UIGraphicsEndImageContext()
    return newImage
  }
}

extension String {
  func match(_ regex: String) -> [[String]] {
    let nsString = self as NSString
    return (try? NSRegularExpression(pattern: regex, options: []))?.matches(in: self, options: [], range: NSMakeRange(0, nsString.length)).map { match in
        (0..<match.numberOfRanges).map { match.range(at: $0).location == NSNotFound ? "" : nsString.substring(with: match.range(at: $0)) }
    } ?? []
  }
}
