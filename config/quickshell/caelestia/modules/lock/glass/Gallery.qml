pragma ComponentBehavior: Bound

import QtQuick
import Qt.labs.folderlistmodel
import Quickshell.Widgets
import qs.components.images
import qs.services
import qs.utils

// Three photos: put images in ~/Pictures/Lockscreen (first 3 are used),
// otherwise falls back to crops of the current wallpaper
Item {
    id: root

    readonly property real gap: 10

    function pick(i: int): string {
        return folder.count > 0 ? folder.get(i % folder.count, "filePath") : Wallpapers.current;
    }

    FolderListModel {
        id: folder

        folder: `file://${Paths.home}/Pictures/Lockscreen`
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.webp", "*.PNG", "*.JPG", "*.JPEG"]
        showDirs: false
        sortField: FolderListModel.Name
    }

    Photo {
        x: 0
        y: 0
        width: (root.width - root.gap) / 2
        height: root.height
        path: root.pick(0)
        align: Image.AlignLeft
    }

    Photo {
        x: (root.width + root.gap) / 2
        y: 0
        width: (root.width - root.gap) / 2
        height: (root.height - root.gap) / 2
        path: root.pick(1)
        align: Image.AlignHCenter
    }

    Photo {
        x: (root.width + root.gap) / 2
        y: (root.height + root.gap) / 2
        width: (root.width - root.gap) / 2
        height: (root.height - root.gap) / 2
        path: root.pick(2)
        align: Image.AlignRight
    }

    component Photo: ClippingRectangle {
        id: photo

        property alias path: img.path
        property int align: Image.AlignHCenter

        radius: 18
        color: Qt.rgba(1, 1, 1, 0.3)
        border.width: 2
        border.color: Qt.rgba(1, 1, 1, 0.7)

        CachingImage {
            id: img

            anchors.fill: parent
            horizontalAlignment: photo.align
        }
    }
}
