//
//  GaleriaViewController.swift
//  UIkit
//
//  Created by user280629 on 5/8/26.
//

import Foundation
#if canImport(UIKit)
import UIKit

final class GaleriaViewController: UIViewController {
    private let obras: [ObraDeArte] = [
        ObraDeArte(
            titulo: "Cores do Centro",
            artista: "Lia Monteiro",
            ano: 2019,
            estilo: "Contemporaneo",
            imagemNome: "obra1",
            descricao: "Interpretacao das ruas e predios historicos de Curitiba."
        ),
        ObraDeArte(
            titulo: "Inverno no Jardim Botanico",
            artista: "Rafael M. Santos",
            ano: 2021,
            estilo: "Impressionismo",
            imagemNome: "obra2",
            descricao: "Paisagem com tons frios inspirada no Jardim Botanico."
        ),
        ObraDeArte(
            titulo: "Memorias da Feirinha",
            artista: "Ana P. Ribas",
            ano: 2018,
            estilo: "Realismo",
            imagemNome: "obra3",
            descricao: "Cena cotidiana de artistas e visitantes no Largo da Ordem."
        ),
        ObraDeArte(
            titulo: "Luz sobre o Museu Oscar Niemeyer",
            artista: "Bruno Tavares",
            ano: 2022,
            estilo: "Moderno",
            imagemNome: "obra4",
            descricao: "Composicao geometrica inspirada no Museu do Olho."
        )
    ]

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)

        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collection.translatesAutoresizingMaskIntoConstraints = false
        collection.backgroundColor = .systemBackground
        collection.dataSource = self
        collection.delegate = self
        collection.register(ObraDeArteCell.self, forCellWithReuseIdentifier: ObraDeArteCell.reuseIdentifier)
        return collection
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Galeria Curitiba"
        view.backgroundColor = .systemBackground
        setupLayout()
    }

    private func setupLayout() {
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

extension GaleriaViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        obras.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ObraDeArteCell.reuseIdentifier,
            for: indexPath
        ) as? ObraDeArteCell else {
            return UICollectionViewCell()
        }

        cell.configure(with: obras[indexPath.item])
        return cell
    }
}

extension GaleriaViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)

        let detalheVC = ObraDetalheViewController(obra: obras[indexPath.item])
        let navController = UINavigationController(rootViewController: detalheVC)
        navController.modalPresentationStyle = .pageSheet
        present(navController, animated: true)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        let columns: CGFloat = 2
        let spacing: CGFloat = 12
        let horizontalInsets: CGFloat = 32
        let totalSpacing = spacing * (columns - 1) + horizontalInsets
        let width = (collectionView.bounds.width - totalSpacing) / columns
        return CGSize(width: width, height: 200)
    }
}
#endif
