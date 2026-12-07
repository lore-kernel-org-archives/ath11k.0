Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86248606A69D
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 03:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhURhDuH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rqNkdAR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=; b=AhURhDuHWKR1is
	rbAkp720nSsXya4ym6RWwUwwXDfZVWt4MqG/67fQ4nwjFGqHTOzqNFy9SXVcLbc4pUaLSVZW5HAJN
	PBdBl2LJulI+Ot3EP1CYpBDeOT6snoLcAInlBoE+FeRG79nnOq8qx95xTRF+VedneSr4Ehl1ZYAeR
	fYiLogBmQpau1qmw/yii6oxSUgLm0izrG6l7J8CQ4dV1O20uNz+Mbz1N2M6dFPQLf8GdcWlCORZC7
	owL3vhUxJ7j1ARcO1vk3ANPSyDVAsBSxNxyp3jE029HcGO9Bs5fCZ5cM7RFjWsp+9ZAfNQThZncxp
	SuG6/5hDKWGByC7JUGQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzr-00000004UpH-45mf;
	Mon, 07 Dec 2026 03:02:35 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzl-00000004Uff-3D4o
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 03:02:32 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55435ba668so159283866b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 19:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612547; x=1797217347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=;
        b=rqNkdAR6qCIaKyI8np6J7ucFLOPOXLvX3lOmLJKlVwPR2MOsh+JPO/0GOFMzNxuVER
         btKVrW8+5fPq1BqWe1qMcxbK+/6fo7n98Uj2mhKhrUazanMwIVHQn309E9exvaalpaLG
         CBfG+bbeOeiDtLMT2ze84OjIumqTuJ3Qg2hVVUjXEYJyv+NSVAUpwpFCl6Bf6kU6gRP6
         t89appsIFhyaTGH/CqOU79Ovnpo6A+pTeykpgNm0Je7H+mzFsWNjuawxNoXHcyXkLDmB
         Ft2ew55l+o4862Wk30g4mAQ10vpNFW7jB/EjkTl0RjlVUBb9Nsu/BmH6j94IJBycseOK
         ZMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612547; x=1797217347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=;
        b=M7K4ObyJ4SbU4Vk2s0iAYkmxGp9bVzdb6Pz2BS2lf7xDyB5oV0Lm5aBcI0Zo9bvY8v
         xHvwVi//5RjbryFwejN7hzKdj80jvUcYCvRr+KPmA9kMxj3tOKzGVKJOP0z/Qwwu/7JR
         cMdQfnr3kn/wAkUVUtVrP0EQ5hx6DxzewbmxGnMa6T7MGZ1KWahViJyAWf7AkTl4u+S2
         4TcEpvpxIPK6iAHHmoVJB+CPPRp4vSKPMtWj+NGiO3k6gjjVYHwx09CiUvU3aLIGEJy0
         rbAX/B2+9sCCBGAu6xpzxueQfAlsPxly5Rdne7WxovqW4jBLxPYxcOQpAcrDSKtz32KV
         eoQw==
X-Forwarded-Encrypted: i=1; AL+hErEKcFZlXdqb7jW+fO0cJiIgw3FWqEVr9rgGIhRpTxTYhMkTBqIZTCulqHoUJi7TkNwtFF+WeZs=@lists.infradead.org
X-Gm-Message-State: APuU4Z9J+ZBizO4ksw1/vp8K8Swtn2dvb9svXCxTrPE9dyz02zh3pAtk
	iPhkpyoiQdNZyOSRRD7bl0qkHHyLcmnT1c3tB3mCmYvZTtYWSmxD3YzYBslofFWW4w==
X-Gm-Gg: AZFdTZfJgLFSGRn5B785VK09ZaKjB4C8PJ0AXjqL6zu3L+H3yxdohGOW5lUZXxc29DG
	IMaJYZrBLAYw/99zluyCkQn5M7ZE1UeQ+6gcA8zq7/ginmCfipe2VBdUeYt/tV98O7C5VGWbxjA
	JFbnXlxUFjrUk6rKn3b9gCkLDK+AvxCB+LnnkS+k6XXMZ+QcGZ9KjTeab6BNJROU4D4zTgXNqGE
	gqH7EimSB1TDfACUirEUYmVfTAdqzvNFwRouByXSh3A2iblTb33j7a+LXmq5cwWvaZcRoO3YEwv
	AE0SSifl/5caxUxOCuXDF8j7eaOZhPLYvjxVZP4Okl1p9g93Q9Ort/HBeNQVbZsuxdnnMcHGHVn
	u2tAHcR9gQe3Mbcq3QKdPLtRWxiE5DQ+FmZWogeqUgkshh/+PcS1RqDOFtc/BZVIOEcq2vV5MV2
	crY6Y/OHmbzyL09MD4OEH1REZnXsrvWNkXjrQOz/8u59TFE1rTF3E6WuH6vYrg6/HRzkF3O5EIy
	jahFyTKQbf5nEsxXFLV/A6oekNdleYCNtPJjxsIrNZo8uw7IYo2YxcAFXBtpKIMGgYy0F/Pd8o1
	AB00UyUQIhbhPWLB26fY+CnnU+L4Mp59hQ1jdm3tF1Cy+mqTjxFyxdDSpZCKArx4euglAZZWFKT
	1eiMZ/1s/C73cabKaWDsfQM0v7PWrcPTR2F8sni20C42ppYnkrmAxmD1t+8QlPyDKiHRjHwpdA4
	FBsGVqDmQCOWBkYDU4qcYrKvBwH5vSwTuNC5GJLdbYtoOcFlCiZWIxt4PSqBVv89I/4wRFibFWf
	TiwWYUVZbuqSzd2uICeMSeYEGdJPlp2vQm/e1t1Rl++rjAf4U6PO8xafbkZwJk0PGMgI9SdaAWg
	3h+UpUem0OK528mlJzlwEQRhUBXY8rP5
X-Received: by 2002:a17:907:3ea8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c5545b4f31amr229893266b.48.1796612547494;
        Sun, 06 Dec 2026 19:02:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 6/9] wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
Date: Mon,  7 Dec 2026 04:02:10 +0100
Message-ID: <20261207030213.849855-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190231_790588_59F400EC 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tell mac80211 that the frames its netdevs send with Ethernet encap may
be TCP batches with fragments (NETIF_F_SG, TSO and TSO6, up to 16
segments), on a device whose TCL takes them (IPQ8074). mac80211 segments
them in software on every other path. As ath11k enables airtime queue
limits, mac80211 also segments a batch whose airtime estimate is more
than it can charge to one frame, or whose station has no known rate
yet. A batch that is dropped returns its airtime charge to its station
through ath11k_dp_tx_drop(), as the other dropped encap frames do.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change. mac80211 v3 accepts only TCP segmentation offloads in
encap_netdev_features; this sets SG, TSO and TSO6.

v2: commit message: mac80211 v2 sets the encap features on every netdev
and takes them away from frames sent without encap, so the message no
longer names netdev types; it segments a batch for AQL because airtime
queue limits v7 enables AQL in ath11k, and a dropped batch returns its
charge through ath11k_dp_tx_drop().

 drivers/net/wireless/ath/ath11k/dp_tx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 2c73c794ae1b9..9f11c41ab3898 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -15,6 +15,12 @@
 #include "peer.h"
 #include "mac.h"
 
+/* Whether the netdevs of this device offer TSO and scatter-gather */
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab)
+{
+	return ab->hw_params.tx_tso;
+}
+
 static enum hal_tcl_encap_type
 ath11k_dp_tx_get_encap_type(struct ath11k_vif *arvif, struct sk_buff *skb)
 {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 53b5df344ef3e..def2fc77031ac 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring, int n);
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab);
 int ath11k_dp_tx_gso(struct ath11k *ar, struct ath11k_vif *arvif,
 		     struct ieee80211_sta *sta, struct sk_buff *skb,
 		     int held_ring);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a2fd2d1fea6f1..b6077f0e39a62 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10731,6 +10731,18 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_ETHERNET) {
 		ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
 		ieee80211_hw_set(ar->hw, SUPPORTS_RX_DECAP_OFFLOAD);
+
+		/*
+		 * The TCL takes a TCP batch whole, with its payload in
+		 * fragments, when the frame goes out with Ethernet encap.
+		 */
+		if (ath11k_dp_tx_tso_wanted(ab)) {
+			ar->hw->encap_netdev_features = NETIF_F_SG |
+							NETIF_F_TSO |
+							NETIF_F_TSO6;
+			ar->hw->encap_gso_max_segs =
+				ATH11K_DP_TX_TSO_MAX_SEGS;
+		}
 	}
 
 	if (cap->nss_ratio_enabled)
-- 
2.53.0


