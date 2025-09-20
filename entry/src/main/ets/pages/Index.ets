import { TabBarClass } from '../models/tab'
import Home from './Home'
import Machine from './Machine'
import My from './My'
import Teach from './Teach'


@Entry
@Component
struct Index {

  @State
  tabBarList: TabBarClass[] = [
    {
      icon: $r('app.media.ic_public_message'),
      name: 'wechat',
      title: '首页',
      selectIcon: $r('app.media.ic_public_message_filled')
    },
    {
      icon: $r('app.media.ic_public_contacts_group'),
      name: 'connect',
      title: '智能问答',
      selectIcon: $r('app.media.ic_public_contacts_group_filled')
    },
    {
      icon: $r('app.media.ic_gallery_discover'),
      name: 'discover',
      title: '科普宣教',
      selectIcon: $r('app.media.ic_gallery_discover_filled')
    },
    {
      icon: $r('app.media.ic_public_contacts'),
      name: 'my',
      title: '个人中心',
      selectIcon: $r('app.media.ic_public_contacts_filled')
    }
  ]
//选中底下图标变颜色
  @State
  currentIndex: number = 0
//相同组件样式
  @Builder
  CommonTabBar(item: TabBarClass) {
    Column() {
      Image(this.tabBarList[this.currentIndex].name === item.name ? item.selectIcon : item.icon)
        .width(20)
        .height(20)

      Text(item.title)
        .fontSize(12)
        .fontColor(this.tabBarList[this.currentIndex].name == item.name ? $r("app.color.primary") :
          $r("app.color.text_primary"))
        .margin({
          top: 5
        })
    }
  }

  build() {

    Column(){
      Tabs({ index: $$this.currentIndex }) {
        ForEach(this.tabBarList, (item: TabBarClass) => {
          TabContent() {
            if (item.name === "wechat") {
              Home()
            } else if (item.name === "connect") {
              Teach()
            } else if (item.name === "discover") {
              Machine()
            } else if (item.name === "my") {
              My()
            }
          }
          .tabBar(this.CommonTabBar(item))
        })
      }
      .barPosition(BarPosition.End)
      .animationDuration(300)
    }
    .width("100%")
    .height("100%")



  }
}