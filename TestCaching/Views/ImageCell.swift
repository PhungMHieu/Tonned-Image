//
//  ImageCell.swift
//  TestCaching
//
//  Created by Tran Dat on 26/2/25.
//

import UIKit

class ImageCell: UICollectionViewCell {
    @IBOutlet weak var itemImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        itemImageView.image = nil
    }

    func configData(photo: UnsplashPhoto) {
        ImageLoader.loadImage(from: photo.urls.regular, isUseCache: true) { [weak self] image in
            guard let self = self, let image = image else { return }
            var filteredImage:UIImage?
            DispatchQueue(label: "queueLoadAnh", qos: .userInitiated, attributes: .concurrent).async{
                filteredImage = image.withTonalFilter
            }
            DispatchQueue.main.asyncAfter(deadline: .now()+0.5) {
                self.itemImageView.image = filteredImage
            }
        }
    }
}
