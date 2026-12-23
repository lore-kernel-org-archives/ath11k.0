Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD0D606A334
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uryBxwUq;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V5jP4uGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=; b=uryBxwUqjseAmf
	2bzWopUTA8I0SYCUyDSbHt0GUYjC2VKqdYrZ+3FVcwO/UuNVSTImSUbwDtkIKZF31PtIsW3ex4XUa
	CWDyotwcqj2P8dfEcy7Dsz0WrLrGbq8oz2RHlImd75FL+DqGK6epo+GHab3ahT6LGt1SfuHWhM62a
	nUASpn+m1sU2+O7EwNUHCsUicG6+0MprG+BMNYtn1f94B0+xhEMnK7wpL4wj+Az1F2tEa0/G0eoe7
	8Kh/OD1wgbjfq552V48Tkn2YKdJILE3D8E0fNnqZIMNQD/EVpiFLDsS4pvH4MlxFltjQwA3xYSC+X
	s4ZXOT0Lszemi3oINAKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG7K-0000000CdYK-01eb;
	Wed, 23 Dec 2026 06:46:30 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG75-0000000CdWb-38G2
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:46:28 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso231427266b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008374; x=1798613174; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=;
        b=V5jP4uGp5qWQ4jgYbV4cfKHAZG64bLzwG5DFJY1L8+QeAdRaTy0ndgo4/IDxUzD45P
         C/ctGlvLwE7M3JfESQkgU4GyNa/DozOEF1lw6pR2q1LBSqfRuw1vLbHL14MjaJIH+jDz
         Zv8ipOgNFDXJmwvDHneeifPVgK+aOhNBIuKDzTObZ/f2pYI1LnG9GI1wqToocvpiqFox
         A5kx6mH3Tyx/0U9e6/OOzNy2AIiSosrx+f1DmR6J0hnUbNkVLO61JpGgmDguIhcA9biy
         yuQtCjr6GOez7tgMSK61mwDe1jqpxDfQRMi2uxtAYgs2yTA6r3oLLF2RzxShyXFwTQ/7
         WI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008374; x=1798613174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=;
        b=arcpoW9bxR8L3zq97qHzBwiDFALjmSn6j5UB1a5iN4SfGhQobA2Ho3r9ztNWvOLSFn
         t+G7hMXc8Bj75SPaLg4pxaOaQj8aAFMvSh+U4x5HruK7Xwh6+eDYMU0sPUKjjOHWwoZF
         SCn+hXqxdLF1RLnAkS3iYdGLm4vTBZVPrUtugejXlPLfSCC6HMf2OOxl6dvS2ATKTFdW
         t8TFPGGCpe/qz0UzL+5XHQlEmRko+KXkGA+OXJ4c0vTDCP2KV8lrwK306dvAzTkc0Iiv
         zCIH/oFFETVatZvLB2GPJ9K8GvKsBWU7I75jkcdhsv0Ur6Wn+lcgqyQUuWiytT8cBs0L
         tzgw==
X-Forwarded-Encrypted: i=1; AL+hErHUzwJO57Fd987BkRgAeqPBQzey2u7yPvwZtZxbXjX/vFDzcF/1FNu846ytoEKl/2FoR5o4zF4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGVALA0aGdySdvVi8V83el42tZqV0DATbWTncKBharN+jHhL03R
	wryYb4hRkC905PKj5k5Bq05bvn00CrElbKGRmxUItaBxh7yKtDqxvB5Fb3T7ZLEH6Q==
X-Gm-Gg: AZFdTZfOOjVJooN6x+UDlSwrsXa6WmScKPOnvIHjKcgFyyyCLUDyAwaBgLlXzL2EQRM
	ogBObVLMyvAJgoKyaNa0IuzNGumstA7xpzzlMr+upHOIMg91fEH26IC6/KQVm+dpnndaV8co3Bz
	mzvGtNMrMOiW0tZNMmCFgij7J7KRVjKf1WxJAYHHPR1v3p2ryHH9T4+Yyis5pAMc4t/1bZs7zt+
	JxFUES5Ri9PxStDQcQbfxSqyn4JiqwwPQrnTaIDXE+MmJPyK45XSWHrxUY03iwPMocbrpM4lRF3
	ybbm6tiS1ZJKw/49NKlt1BRmo4W4Yxwemf0/Hj2SoGKsPXOE8/1EChnvuF24U2nEK0adlCs9p+O
	SXTrCUtzbk/xotgNKpPTwu9NJY4ny8L5uXU9ItQU/h/nI8Is2FS1kH/kSBa0EL/egF8NSW8eYep
	yG58UTeWkGvxTx7C2GYjxg59h2fxTBax4gef4Szzt9BlGTvu98r6MWxQyrRh7I1KvjtbvszmmS+
	ZuugafPEEX5LqsJ0x9dA8YzqewPYhI18GWJRDT4hNOBYv4g1YpWZ62B7nMX3hX+vaWmcbI+x/YU
	bs8XMrqsQZ3odE408QyoTpBSblEn9Vk/YudJyRxmnUAbK9K32YRTyKj2hQXGQzd1YbIMDQajyFw
	hGOCodQOK9LEDCtmvtigLambke2KX+l5GdriI3/FOTV/EP/3CoFU4NezhLUFHhUFrF8x8cew7ox
	Scib7uj7mTiHkvTUomOoiHKUBFEonZcubAvAXY43ih1tcumXnE6dRvJSqFl1MBa41mVBjYcPAq+
	h7S1ocYKAltUg6sVUDAqJXBFxuDLBTyasAI18ioqcLLKFJ4R//1bVjOvYozZKVysXjOTzGcoJtY
	bYPnGKdVMf76Pywv2we9N+08gXzJN1u5tw==
X-Received: by 2002:a17:907:3f8d:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c59ea7fdd94mr253733366b.17.1798008374110;
        Tue, 22 Dec 2026 22:46:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 4/4] wifi: ath11k: encrypt the group frames of AP_VLANs in hardware
Date: Wed, 23 Dec 2026 07:46:08 +0100
Message-ID: <9885b9d94d2c01028640c57b8407a0ec27a7da23.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224615_858258_151EB207 
X-CRM114-Status: GOOD (  26.97  )
X-Spam-Score: -2.1 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware can hold several group keys per vdev. A key is installed
with a group key ID, and a frame names the ID in the HTT descriptor in
front of it. Without one it uses the GTK of the BSS.

Enable this on AP vdevs where the firmware announces it, give each GTK of
an AP_VLAN an ID of its own, and set the ID in its frames. The ID that
has been free for the longest time is used next, because a frame may
still wait in the firmware when its key is replaced. When all IDs are
taken, mac80211 encrypts the frames.

Do not clear a key in the firmware when mac80211 removes it. A clear with
an install right behind it can leave the firmware without a key, as the
comment in ath11k_mac_op_set_key() describes for the GTK of the BSS. The
firmware then keeps all group frames until the next rekey. The next key
with the same ID replaces the old one.

The driver does not know how far the firmware has counted the packet
number of a key. When mac80211 installs a key again that was in use, go on
with it in software from 2^40, which takes more than 100 days to reach at
100000 frames a second. The next rekey brings the VLAN back to hardware.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  8 +++
 drivers/net/wireless/ath/ath11k/dp.h    |  6 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 45 +++++++++++---
 drivers/net/wireless/ath/ath11k/mac.c   | 79 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wmi.c   |  7 +++
 drivers/net/wireless/ath/ath11k/wmi.h   |  4 ++
 6 files changed, 140 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a3d458704b0a1..37e89b80d7cf6 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
+#include <linux/kfifo.h>
 #include <linux/bitfield.h>
 #include <linux/dmi.h>
 #include <linux/ctype.h>
@@ -47,6 +48,9 @@
 #define ATH11K_PRB_RSP_DROP_THRESHOLD ((ATH11K_TX_MGMT_TARGET_MAX_SUPPORT_WMI * 3) / 4)
 
 #define ATH11K_INVALID_HW_MAC_ID	0xFF
+
+#define ATH11K_MAX_GROUP_KEYS	32
+#define ATH11K_GTK_SW_PN	BIT_ULL(40)
 #define ATH11K_CONNECTION_LOSS_HZ	(3 * HZ)
 
 /* SMBIOS type containing Board Data File Name Extension */
@@ -120,6 +124,7 @@ struct ath11k_skb_cb {
 	u8 eid;
 	u8 flags;
 	u8 pkt_offset;
+	u8 group_key_id;
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
@@ -416,6 +421,9 @@ struct ath11k_vif {
 	u32 num_stations;
 	bool reinstall_group_keys;
 
+	/* free IDs for the GTKs of the AP_VLANs, protected by ar->conf_mutex */
+	DECLARE_KFIFO(group_key_ids, u8, ATH11K_MAX_GROUP_KEYS);
+
 	struct ath11k_reg_tpc_power_info reg_tpc_info;
 
 	/* Must be last - ends in a flexible-array member.
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 3e4d070b49c1b..b83f89716350c 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -302,8 +302,10 @@ struct ath11k_dp {
 #define HTT_TCL_META_DATA_PEER_ID		GENMASK(15, 2)
 
 #define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE	BIT(8)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_KEY_FLAGS	BIT(9)
 #define HTT_TX_MSDU_DESC_EXT_INFO0_ENCRYPT_TYPE		GENMASK(16, 15)
 #define HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL	BIT(31)
+#define HTT_TX_MSDU_DESC_EXT_INFO2_KEY_FLAGS		GENMASK(15, 8)
 
 #define HTT_TX_MSDU_DESC_EXT_ALIGN	8
 
@@ -312,7 +314,9 @@ struct ath11k_dp {
  */
 struct htt_tx_msdu_desc_ext {
 	__le32 info0;
-	__le32 rsvd[6];
+	__le32 info1;
+	__le32 info2;
+	__le32 rsvd[4];
 } __packed;
 
 #define HTT_TX_WBM_COMP_STATUS_OFFSET 8
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5ed7b9346a9ee..a74b153103762 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -91,8 +91,8 @@ static bool ath11k_dp_tx_is_sw_encrypted(struct ath11k_base *ab,
 	       !test_bit(ATH11K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags);
 }
 
-static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
-					struct hal_tx_info *ti)
+static int ath11k_dp_tx_push_htt_desc(struct sk_buff *skb, struct hal_tx_info *ti,
+				      u32 info0, u32 info2)
 {
 	const u32 len = ALIGN(sizeof(struct htt_tx_msdu_desc_ext),
 			      HTT_TX_MSDU_DESC_EXT_ALIGN);
@@ -108,17 +108,43 @@ static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
 
 	desc = skb_push(skb, ti->pkt_offset);
 	memset(desc, 0, ti->pkt_offset);
-	desc->info0 = cpu_to_le32(HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE |
+	desc->info0 = cpu_to_le32(info0 |
 				  HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL);
+	desc->info2 = cpu_to_le32(info2);
 
 	ti->meta_data_flags |= HTT_TCL_META_DATA_VALID_HTT;
 	ti->flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
+
+	return 0;
+}
+
+static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
+					struct hal_tx_info *ti)
+{
+	int ret;
+
+	ret = ath11k_dp_tx_push_htt_desc(skb, ti,
+					 HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE,
+					 0);
+	if (ret)
+		return ret;
+
 	ti->encap_type = HAL_TCL_ENCAP_TYPE_RAW;
 	ti->encrypt_type = HAL_ENCRYPT_TYPE_OPEN;
 
 	return 0;
 }
 
+/* Without the ID the firmware would use the GTK of the AP */
+static int ath11k_dp_tx_push_group_key_id(struct sk_buff *skb,
+					  struct hal_tx_info *ti)
+{
+	return ath11k_dp_tx_push_htt_desc(skb, ti,
+					  HTT_TX_MSDU_DESC_EXT_INFO0_VALID_KEY_FLAGS,
+					  FIELD_PREP(HTT_TX_MSDU_DESC_EXT_INFO2_KEY_FLAGS,
+						     ATH11K_SKB_CB(skb)->group_key_id));
+}
+
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb)
 {
@@ -269,12 +295,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto fail_remove_idr;
 	}
 
-	if (unlikely(sw_encrypted)) {
+	if (unlikely(sw_encrypted))
 		ret = ath11k_dp_tx_push_no_encrypt(skb, &ti);
-		if (ret) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			goto fail_remove_idr;
-		}
+	else if (unlikely(skb_cb->group_key_id))
+		ret = ath11k_dp_tx_push_group_key_id(skb, &ti);
+	else
+		ret = 0;
+	if (unlikely(ret)) {
+		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+		goto fail_remove_idr;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 5d3f97fc8420b..e48c85676b8c9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4382,6 +4382,9 @@ static int ath11k_install_key(struct ath11k_vif *arvif,
 		.macaddr = macaddr,
 	};
 
+	if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN)
+		arg.group_key_id = key->hw_key_idx;
+
 	lockdep_assert_held(&arvif->ar->conf_mutex);
 
 	reinit_completion(&ar->install_key_done);
@@ -4509,6 +4512,70 @@ static int ath11k_set_group_keys(struct ath11k_vif *arvif)
 	return first_errno;
 }
 
+static int ath11k_mac_set_vlan_gtk(struct ath11k_vif *arvif, enum set_key_cmd cmd,
+				   struct ieee80211_key_conf *key)
+{
+	const u8 *addr = arvif->vif->addr;
+	int ret;
+	u8 id;
+
+	lockdep_assert_held(&arvif->ar->conf_mutex);
+
+	/* Not cleared in the firmware, see ath11k_mac_op_set_key() */
+	if (cmd == DISABLE_KEY) {
+		kfifo_put(&arvif->group_key_ids, key->hw_key_idx);
+		return 0;
+	}
+
+	/* In use before, with an unknown packet number */
+	if (key->hw_key_idx || atomic64_read(&key->tx_pn)) {
+		if (atomic64_read(&key->tx_pn) < ATH11K_GTK_SW_PN)
+			atomic64_set(&key->tx_pn, ATH11K_GTK_SW_PN);
+		return 1;
+	}
+
+	if (!kfifo_get(&arvif->group_key_ids, &id))
+		return 1;	/* use the key in software */
+
+	key->hw_key_idx = id;
+	ret = ath11k_install_key(arvif, key, cmd, addr, WMI_KEY_GROUP);
+	if (ret) {
+		kfifo_put(&arvif->group_key_ids, id);
+		return 1;
+	}
+
+	return 0;
+}
+
+static void ath11k_mac_enable_group_keys(struct ath11k_vif *arvif)
+{
+	struct ath11k *ar = arvif->ar;
+	int ret;
+	u8 id;
+
+	if (!ieee80211_hw_check(ar->hw, SUPPORTS_AP_VLAN_GTK) ||
+	    arvif->vif->type != NL80211_IFTYPE_AP)
+		return;
+
+	INIT_KFIFO(arvif->group_key_ids);
+
+	ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
+					    WMI_VDEV_PARAM_ENABLE_MULTI_GROUP_KEY, 1);
+	if (!ret)
+		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
+						    WMI_VDEV_PARAM_NUM_GROUP_KEYS,
+						    ATH11K_MAX_GROUP_KEYS);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to enable the group keys of vdev %d: %d\n",
+			    arvif->vdev_id, ret);
+		return;
+	}
+
+	/* 0 is no ID */
+	for (id = 1; id < ATH11K_MAX_GROUP_KEYS; id++)
+		kfifo_put(&arvif->group_key_ids, id);
+}
+
 static int ath11k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 				 struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 				 struct ieee80211_key_conf *key)
@@ -4538,6 +4605,11 @@ static int ath11k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN) {
+		ret = ath11k_mac_set_vlan_gtk(arvif, cmd, key);
+		goto exit;
+	}
+
 	if (sta)
 		peer_addr = sta->addr;
 	else if (arvif->vdev_type == WMI_VDEV_TYPE_STA)
@@ -6616,6 +6688,8 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	if (key) {
 		skb_cb->cipher = key->cipher;
 		skb_cb->flags |= ATH11K_SKB_CIPHER_SET;
+		if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN)
+			skb_cb->group_key_id = key->hw_key_idx;
 	}
 
 	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
@@ -7292,6 +7366,7 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 	spin_unlock_bh(&ar->data_lock);
 
 	ath11k_mac_op_update_vif_offload(hw, vif);
+	ath11k_mac_enable_group_keys(arvif);
 
 	nss = get_num_chains(ar->cfg_tx_chainmask) ? : 1;
 	ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
@@ -10737,6 +10812,10 @@ static int __ath11k_mac_register(struct ath11k *ar)
 		ar->hw->netdev_features = NETIF_F_HW_CSUM;
 		ieee80211_hw_set(ar->hw, SW_CRYPTO_CONTROL);
 		ieee80211_hw_set(ar->hw, SUPPORT_FAST_XMIT);
+
+		if (test_bit(WMI_TLV_SERVICE_VDEV_MULTI_GROUP_KEY_SUPPORT,
+			     ab->wmi_ab.svc_map))
+			ieee80211_hw_set(ar->hw, SUPPORTS_AP_VLAN_GTK);
 	}
 
 	if (test_bit(WMI_TLV_SERVICE_BIOS_SAR_SUPPORT, ar->ab->wmi_ab.svc_map) &&
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..94cb62aa02d89 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -1867,6 +1867,8 @@ int ath11k_wmi_vdev_install_key(struct ath11k *ar,
 	cmd->key_len = arg->key_len;
 	cmd->key_txmic_len = arg->key_txmic_len;
 	cmd->key_rxmic_len = arg->key_rxmic_len;
+	cmd->is_group_key_id_valid = !!arg->group_key_id;
+	cmd->group_key_id = arg->group_key_id;
 
 	if (arg->key_rsc_counter)
 		memcpy(&cmd->key_rsc_counter, &arg->key_rsc_counter,
@@ -4241,6 +4243,7 @@ ath11k_wmi_copy_resource_config(struct wmi_resource_config *wmi_cfg,
 	wmi_cfg->bpf_instruction_size = tg_cfg->bpf_instruction_size;
 	wmi_cfg->max_bssid_rx_filters = tg_cfg->max_bssid_rx_filters;
 	wmi_cfg->use_pdev_id = tg_cfg->use_pdev_id;
+	wmi_cfg->max_num_group_keys = tg_cfg->max_num_group_keys;
 	wmi_cfg->flag1 = tg_cfg->flag1;
 	wmi_cfg->peer_map_unmap_v2_support = tg_cfg->peer_map_unmap_v2_support;
 	wmi_cfg->sched_params = tg_cfg->sched_params;
@@ -4481,6 +4484,10 @@ int ath11k_wmi_cmd_init(struct ath11k_base *ab)
 		     ab->wmi_ab.svc_map))
 		config.is_reg_cc_ext_event_supported = 1;
 
+	if (test_bit(WMI_TLV_SERVICE_VDEV_MULTI_GROUP_KEY_SUPPORT,
+		     ab->wmi_ab.svc_map))
+		config.max_num_group_keys = ATH11K_MAX_GROUP_KEYS;
+
 	memcpy(&wmi_ab->wlan_resource_config, &config, sizeof(config));
 
 	init_param.res_cfg = &wmi_ab->wlan_resource_config;
diff --git a/drivers/net/wireless/ath/ath11k/wmi.h b/drivers/net/wireless/ath/ath11k/wmi.h
index b2dade0516ac7..16256ffd81c5a 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.h
+++ b/drivers/net/wireless/ath/ath11k/wmi.h
@@ -1102,6 +1102,8 @@ enum wmi_tlv_vdev_param {
 	WMI_VDEV_PARAM_ENABLE_BCAST_PROBE_RESPONSE,
 	WMI_VDEV_PARAM_FILS_MAX_CHANNEL_GUARD_TIME,
 	WMI_VDEV_PARAM_HE_LTF = 0x74,
+	WMI_VDEV_PARAM_ENABLE_MULTI_GROUP_KEY = 0x76,
+	WMI_VDEV_PARAM_NUM_GROUP_KEYS = 0x77,
 	WMI_VDEV_PARAM_ENABLE_DISABLE_RTT_RESPONDER_ROLE = 0x7d,
 	WMI_VDEV_PARAM_BA_MODE = 0x7e,
 	WMI_VDEV_PARAM_AUTORATE_MISC_CFG = 0x80,
@@ -3690,6 +3692,7 @@ struct wmi_vdev_install_key_arg {
 	u32 key_txmic_len;
 	u32 key_rxmic_len;
 	u64 key_rsc_counter;
+	u32 group_key_id;
 	const void *key_data;
 };
 
@@ -5800,6 +5803,7 @@ struct target_resource_config {
 	u32 bpf_instruction_size;
 	u32 max_bssid_rx_filters;
 	u32 use_pdev_id;
+	u32 max_num_group_keys;
 	u32 peer_map_unmap_v2_support;
 	u32 sched_params;
 	u32 twt_ap_pdev_count;
-- 
2.53.0


