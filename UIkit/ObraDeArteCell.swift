//
//  ObraDeArteCell.swift
//  UIkit
//
//  Created by user280629 on 5/8/26.
//

import Foundation
#if canImport(UIKit)
import UIKit

final class ObraDeArteCell: UICollectionViewCell {
    static let reuseIdentifier = "ObraDeArteCell"

    private let imagemView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .systemGray5
        imageView.layer.cornerRadius = 8
        imageView.tintColor = .secondaryLabel
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let tituloLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        label.numberOfLines = 2
        return label
    }()

    private let artistaLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 1
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imagemView.image = nil
        tituloLabel.text = nil
        artistaLabel.text = nil
    }

    func configure(with obra: ObraDeArte) {
        tituloLabel.text = obra.titulo
        artistaLabel.text = obra.artista
        imagemView.image = UIImage(named: obra.imagemNome) ?? UIImage(systemName: "photo")
    }

    private func setupView() {
        contentView.backgroundColor = .systemGray6
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true

        contentView.addSubview(imagemView)

        let stack = UIStackView(arrangedSubviews: [tituloLabel, artistaLabel])
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            imagemView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            imagemView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            imagemView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            imagemView.heightAnchor.constraint(equalToConstant: 110),

            stack.topAnchor.constraint(equalTo: imagemView.bottomAnchor, constant: 10),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12)
        ])
    }
}
#endif
