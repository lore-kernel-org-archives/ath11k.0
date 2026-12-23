Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622C1606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iOBPE4cX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wtBmPhv1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=; b=iOBPE4cXNvaMi8
	qVCTPNfe6T1wyn0AVrErxyuIDLtf7tdea+LRRa8+9wtTNFwPdOFKlxNw/94PHIglrvyVon9KlWQys
	OcfMbqDUYypsd3EkuZv8vjV3z7R880DM2FaYgT33BEV2yZdhpqJ8Z77/ol+Z/YDHN1VvHQu/jAKOJ
	o6zeCyauREcRwee803K8bkhR3orXCmfXDL+UpR/BDmfjBgWBj9PssRuIlWLN/afL2ns7x5qWagweb
	8iqlop+MpAQxuPNPc0JfmVJujil0+nENdfep/0cZkj2i5TbRQC2K7JEsb6axNcTJhCNE3Uk/6/8av
	TsbevA6nT4zrKMU/xuAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG5Q-0000000Cd0h-41vY;
	Wed, 23 Dec 2026 06:44:32 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG5J-0000000CcyT-2ZjD
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:44:31 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3bcc2169730so16156461fa.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008264; x=1798613064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=;
        b=wtBmPhv1vMAlCab20RZ9axf2yNgE2Kc/sTL+mPTiO3sg/hhsAPN5BdrR72U+FgPWeL
         T9qPswhSBC9uHXIISyXOMthrHW8/Xyp5whJfRrUK1ALzpOoyWEvM/sqRszvZ8go3gwjK
         e0vARmwbEiZD+F0hxnX9FhxARqXxBmXhcm6CsQx/P4vdTX0cqfZq0vqx2eUP9yqM2YFX
         FIyIc6hfbB9WWlqtzH/ArzdYXZTstGjQ2GBSCDVhDHru8qwT/5Ib5M3iCSQ1sAvMEFuv
         fRdZ28Y6lrKldvVkBlttn9Kl4eAISDLBLSRLy8rHuXPIAX568YwLhbCrEsnjCLQcu8hU
         xHsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008264; x=1798613064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id5U0ikVEG7jN7t7jQWwI0Ld1l5UlhaEka7UKxTupgc=;
        b=Gx6eFts4nM8L8Z+fzsicp+CaExbX8zaG0QoXBeV6kj4XK/M/bCcovFuHr+xlAfR2s8
         8fWo8M2gHO3WBQnCFuO6kMPhRX/skvbYnKV5BSaK/31rJa4mLNuOzdQBqo4YtjX8TfPv
         j/Lj3CO95vr+7cXlVAuXw8YrNTAI1lvzWwgwp6+kqoFDIDTdnkEa0MKr7otcj77nTt3o
         hrpngzhzoqrQlDSzCr4Ilr2qRDuQeEslwLCnfZ5ICtU3t31m6u+qOqLkECoUGypf7iFJ
         VK5tXqF6nI8cKf+HUKecD8Cjy+6ZekAlWD8MXJWcDrE0bTZvON/fsa+91KaKdLCwEQyb
         rSTw==
X-Gm-Message-State: AB4q+uGfqb79XeCVE8rk+Cm3edTyQp97/iLybHcRNbU5hNSIVwca+I7B
	ozYj31ph0Y6eB8P5SdzGKicxutE0Q0h4arirU/OhI4/EToJeAD0XNdJYSUpmWGUOO5jHsCizTKh
	j4V228SqT
X-Gm-Gg: AZFdTZeWsYq7+XOSn61jHzgIKzM2WmVhkvTg+1YvlLR7Q+9fb58yjaeZhp7pxUrrSif
	XcCosXcEtENEGLhGiCpuRsm+utY7U50NqDRobCtZrLfAJXuXbh1nk9UA9cRed6QYopLB9o8ZFy2
	qsovLrDw5lqF7r0heNSCBUjXhnrNGQuzuq5dVc1NVxoOe0GbK5KkDS+r4fRaHLpxDiw7TN0nKAK
	56l3RwvTCXqGi4GMvv7ZL0ladDrCVrjZDojIrHqqXTo7Xd+/gSsh+KISzIMeNRhNfP0yVA735db
	+uWXdqJdoUvYpblujGmpAbxy3coXFkYXQVz3EaFh1LbxPNvpq3YnX3urz8AmW9LMDFh3Zx48kiG
	mp7cUHrE22wQcUY8DeRI17Hj+0Wa25zp+X0PrbbbwkJpk53mvI9dCuEAGdGDTSnFlxBd1iPsd/Y
	XFAm0w8yyjJXLy5Cf/ApWtD8ouBdB3FLXVVb3Q/r9aG2CGqTQO4vSiM6prm4OIMTFuoCrIZmmWi
	68ldjzZL4yu5tub41kV6zPheLhO1Se9Udp4qqE1+v9DPpVqH80hm95o9it/E5RsxbxkHs959yLm
	zAZ4ZvR91mCKVx/5nO8UHT5GbDKlau+ES9tVDWYjS8KS3nc6Qt4C47/0YmBDNBHgW3xqh3OisPX
	hGcDXkqcUBsidJ4ZD9Dc0UF96Gcr4ec0b2VSYux/d2oGV0UTArxdLJ/ExGXLk3XBGq8A762C5Gj
	qv9AP8Kq4vff2azx47Sxs696yR20H8BfmxLL4ECOW6t1hVfzppFBuL279qrZbpi61lV8Dpq6L1D
	vGjo7sXCpPYETAHLCToRyMQYcl4f/iuZMm3XpNLhHKAsZARBqmmizZ1hy0vmpTWnxdmTb/YZysF
	EUxelvwcIEI6Q7ZJ5jEx6XOFt6vsILOL4Q==
X-Received: by 2002:a05:6402:510f:b0:6d0:e305:858f with SMTP id 4fb4d7f45d1cf-6d2ffabd002mr2553559a12.13.1798007907789;
        Tue, 22 Dec 2026 22:38:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath11k: support AP_VLAN interfaces
Date: Wed, 23 Dec 2026 07:38:14 +0100
Message-ID: <aaffb718bc90dd3297dbdb78b3398cce080a8f3b.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224429_039039_B3019889 
X-CRM114-Status: GOOD (  24.42  )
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

hostapd moves the stations of a dynamic VLAN, or of a passphrase with a
VLAN ID, to an AP_VLAN interface per VLAN, each with a group key of its
own. mac80211 encrypts with that key in software and does not hand it to
the driver (ieee80211_key_enable_hw_accel()), so it leaves a driver with
SW_CRYPTO_CONTROL to advertise the interface type itself, if it can send
frames encrypted in software. ath11k cannot: it would pass such a frame to
the hardware as a native Wi-Fi one, to be encrypted once more with the
group key of the vdev.

Send it through the firmware in raw mode instead, behind an HTT MSDU
extension descriptor that says not to encrypt it, and remove the
descriptor on completion, where mac80211 reads the 802.11 header again.

An AP_VLAN can be without a group key, after it was set down and up for
example. The hardware would encrypt its group frames with the group key of
the vdev, for the stations of the AP to read. Drop them.

Advertise AP_VLAN on the AP chips: IPQ8074, IPQ6018, IPQ5018 and QCN9074.

Seevalamuthu Mariappan posted this use of the descriptor in 2022 [1].

Link: https://lore.kernel.org/linux-wireless/1641786090-10232-1-git-send-email-quic_seevalam@quicinc.com/ # [1]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c  |  4 ++
 drivers/net/wireless/ath/ath11k/core.h  |  1 +
 drivers/net/wireless/ath/ath11k/dp.h    | 14 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 68 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.c   | 35 ++++++++++++-
 5 files changed, 117 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..f988c2f711064 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -82,6 +82,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = false,
@@ -168,6 +169,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = false,
@@ -346,6 +348,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_AP_VLAN) |
 					BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = true,
 		.full_monitor_mode = true,
@@ -700,6 +703,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.htt_peer_map_v2 = true,
 		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
 			BIT(NL80211_IFTYPE_AP) |
+			BIT(NL80211_IFTYPE_AP_VLAN) |
 			BIT(NL80211_IFTYPE_MESH_POINT),
 		.supports_monitor = false,
 		.supports_sta_ps = false,
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index ff1e0b4208587..ca8ae4792a570 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -119,6 +119,7 @@ struct ath11k_skb_cb {
 	dma_addr_t paddr;
 	u8 eid;
 	u8 flags;
+	u8 pkt_offset;
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..3e4d070b49c1b 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -301,6 +301,20 @@ struct ath11k_dp {
 /* peer meta data */
 #define HTT_TCL_META_DATA_PEER_ID		GENMASK(15, 2)
 
+#define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE	BIT(8)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_ENCRYPT_TYPE		GENMASK(16, 15)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL	BIT(31)
+
+#define HTT_TX_MSDU_DESC_EXT_ALIGN	8
+
+/* In front of a frame sent with HTT_TCL_META_DATA_VALID_HTT, at an address
+ * aligned to HTT_TX_MSDU_DESC_EXT_ALIGN.
+ */
+struct htt_tx_msdu_desc_ext {
+	__le32 info0;
+	__le32 rsvd[6];
+} __packed;
+
 #define HTT_TX_WBM_COMP_STATUS_OFFSET 8
 
 #define HTT_INVALID_PEER_ID	0xffff
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..10a27aa70cb46 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -79,6 +79,46 @@ enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher)
 	}
 }
 
+static bool ath11k_dp_tx_is_sw_encrypted(struct ath11k_base *ab,
+					 struct sk_buff *skb)
+{
+	struct ieee80211_hdr *hdr = (void *)skb->data;
+	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
+
+	return !(skb_cb->flags & (ATH11K_SKB_HW_80211_ENCAP |
+				  ATH11K_SKB_CIPHER_SET)) &&
+	       ieee80211_has_protected(hdr->frame_control) &&
+	       !test_bit(ATH11K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags);
+}
+
+static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
+					struct hal_tx_info *ti)
+{
+	const u32 len = ALIGN(sizeof(struct htt_tx_msdu_desc_ext),
+			      HTT_TX_MSDU_DESC_EXT_ALIGN);
+	struct htt_tx_msdu_desc_ext *desc;
+	int ret;
+
+	ret = skb_cow_head(skb, len + HTT_TX_MSDU_DESC_EXT_ALIGN - 1);
+	if (ret)
+		return ret;
+
+	ti->pkt_offset = len + ((unsigned long)skb->data &
+				(HTT_TX_MSDU_DESC_EXT_ALIGN - 1));
+
+	desc = skb_push(skb, ti->pkt_offset);
+	memset(desc, 0, ti->pkt_offset);
+	desc->info0 = cpu_to_le32(HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE |
+				  HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL);
+
+	ti->meta_data_flags |= HTT_TCL_META_DATA_VALID_HTT;
+	ti->flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
+	ti->encap_type = HAL_TCL_ENCAP_TYPE_RAW;
+	ti->encrypt_type = HAL_ENCRYPT_TYPE_OPEN;
+
+	return 0;
+}
+
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb)
 {
@@ -98,6 +138,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	u32 ring_selector = 0;
 	u8 ring_map = 0;
 	bool tcl_ring_retry;
+	bool sw_encrypted;
 
 	if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)))
 		return -ESHUTDOWN;
@@ -106,12 +147,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		     !ieee80211_is_data(hdr->frame_control)))
 		return -EOPNOTSUPP;
 
+	sw_encrypted = ath11k_dp_tx_is_sw_encrypted(ab, skb);
+
 	pool_id = skb_get_queue_mapping(skb) & (ATH11K_HW_MAX_QUEUES - 1);
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
 tcl_ring_sel:
 	tcl_ring_retry = false;
+	hdr = (void *)skb->data;	/* a retry may find a new head */
 
 	ti.ring_id = ring_selector % num_tx_rings;
 	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
@@ -190,7 +234,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	switch (ti.encap_type) {
 	case HAL_TCL_ENCAP_TYPE_NATIVE_WIFI:
-		ath11k_dp_tx_encap_nwifi(skb);
+		/* The MIC covers the QoS control field */
+		if (likely(!sw_encrypted))
+			ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
 		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
@@ -209,15 +255,24 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto fail_remove_idr;
 	}
 
+	if (unlikely(sw_encrypted)) {
+		ret = ath11k_dp_tx_push_no_encrypt(skb, &ti);
+		if (ret) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			goto fail_remove_idr;
+		}
+	}
+
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
 		ret = -ENOMEM;
-		goto fail_remove_idr;
+		goto fail_pull;
 	}
 
-	ti.data_len = skb->len;
+	ti.data_len = skb->len - ti.pkt_offset;
+	skb_cb->pkt_offset = ti.pkt_offset;
 	skb_cb->paddr = ti.paddr;
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
@@ -270,7 +325,10 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return 0;
 
 fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+	dma_unmap_single(ab->dev, ti.paddr, skb->len, DMA_TO_DEVICE);
+
+fail_pull:
+	skb_pull(skb, ti.pkt_offset);
 
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
@@ -343,6 +401,7 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		wake_up(&ar->dp.tx_empty_waitq);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
+	skb_pull(msdu, skb_cb->pkt_offset);
 
 	if (!skb_cb->vif) {
 		ieee80211_free_txskb(ar->hw, msdu);
@@ -569,6 +628,7 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	skb_cb = ATH11K_SKB_CB(msdu);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
+	skb_pull(msdu, skb_cb->pkt_offset);
 
 	if (unlikely(!rcu_access_pointer(ab->pdevs_active[ar->pdev_idx]))) {
 		ieee80211_free_txskb(ar->hw, msdu);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7cd595920c198..db926d1670ff0 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6553,6 +6553,35 @@ static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
 	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
 }
 
+/* On an AP with encryption, a group frame that mac80211 has no key for is one
+ * of an AP_VLAN without a GTK, unless it was injected. The firmware would
+ * encrypt it with the GTK of the AP.
+ */
+static bool ath11k_mac_tx_lacks_gtk(struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta,
+				    struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+
+	if (info->control.hw_key || sta ||
+	    info->flags & IEEE80211_TX_CTL_INJECTED ||
+	    arvif->vif->type != NL80211_IFTYPE_AP)
+		return false;
+
+	/* wpaie_present of a nontransmitted BSS is the one of another BSS */
+	if (!arvif->rsnie_present &&
+	    (!arvif->wpaie_present || arvif->vif->bss_conf.nontransmitted))
+		return false;
+
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)
+		return is_multicast_ether_addr(skb->data);
+
+	return ieee80211_is_data_present(hdr->frame_control) &&
+	       is_multicast_ether_addr(hdr->addr1) &&
+	       !ieee80211_has_protected(hdr->frame_control);
+}
+
 static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 			     struct ieee80211_tx_control *control,
 			     struct sk_buff *skb)
@@ -6568,7 +6597,11 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	bool is_prb_rsp;
 	int ret;
 
-	/* needs info->control, which skb_cb overlays */
+	/* These need info->control, which skb_cb overlays */
+	if (unlikely(ath11k_mac_tx_lacks_gtk(arvif, control->sta, skb))) {
+		ieee80211_free_txskb(hw, skb);
+		return;
+	}
 	ath11k_mac_tx_to_ethernet(skb);
 
 	memset(skb_cb, 0, sizeof(*skb_cb));
-- 
2.53.0


