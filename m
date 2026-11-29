Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F59606A337
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JZ6llWde;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GjK+meR9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=; b=JZ6llWdeKEM0kZ
	4TSztKkSxcSJPHw5UM6CtVDuyqrsqpz+TUsXjYJmNlvzdevHeaoV8yPhbFjUGWg6jpfNw0/b0i9iy
	wy243o1sTkAzgS+wXG0a7UQ1s2kU4LBhqHTiSFf6fRq5S0/twvAoiPd9kJ1pCQqw651snRFnFeG5m
	/FE/oqVSVGABs35asl99TotHn1GbkwbTAOjN3Rvm1nhwNyxksK2iLSNSIYBj7AwbTOJj9WH0OWsKr
	TGIQ0KLv+1jpCxXGixUtuI6Ursu4+6OCWU3o7GpFVQTlRzZSLGfTuKqB8eViESxOlEKGA/R1uIqtp
	0pa5z/ETJNBBqBhGEXyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoS-00000001N8H-0b1n;
	Sun, 29 Nov 2026 00:30:40 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoP-00000001N6l-1PXU
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:30:38 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7481077a12.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912235; x=1796517035; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=;
        b=GjK+meR9+ozMfH5wugCe99T7PggVB2YYB/ioyxQ055p0/yAUFLYwrfWchPQu4QwJ18
         8d6p4NHkHoTl7EgDHS9biKyCoXhazV0YzcXu/+Tm7Ai6O91aoakVhq4XX07QZNAiUTw8
         DdtD6dwbqzbCh9tonmY/37suzZl8SbSC0Z8PtsWdCkcfWKFo7PKlj6YWVmuAvRsj89K0
         o9AGDr4VHDt3greT/Y1ilLDCKlXDkbNAFPJ9szghWiyvXiDyIerw5tF+wDzRIThnwILW
         fzcUOqPEKGaJBbsKQjBEWTCgPHd9UnjlpR7UdoECAMDQaz7bsg1zGNSb84zlwzazUCe6
         6MSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912235; x=1796517035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=;
        b=drtLwaOWnvbphRUMrOSKM4TFUTYod1McXCK1zruiN9F/MaW7/gOFHDX/lOi9tUIWYb
         f+0DIwTo3SmvrCPpTKRMBCAZEuAxb38ak9W8P15Wd0B8vIwv4ueJ1KCayXimUyLK6Ww3
         N8jIbv5w+kvTKql8NTg+Cnw4ETkBkV9pJi+ZxwjDtbnb6ow1gzhYFwyPmho/VmdFQ6HL
         LWhZ1UeScmJ9Rk+6diIsvcASCMR6U/iaJiASpnyjq61M5ks56vo8Pm9SzQAyyHaIDlQY
         yva3vxwbG6e2lAbXzZvZDTr4tQ8tzbZv5z5CH93TjRUVRJagpZBxE2Fit/3xzza5XNQc
         D6OA==
X-Forwarded-Encrypted: i=1; AL+hErFPNWKG1Y7FGWmbuP7E49mSqyTuGU/zcQ8VVHojEc5nqtmkvQBsSoZHhEhrKTxz14E6UKBXEL4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+/SuDZFP0DdCpO23cxf+gpcKV2sduVJX//hWZJH4u9g5hWeWpV
	VpxiIlkDoKaWPl+H5/10Usxb2QrURg9JFinB+ogZzlPkVR+OhMlp7qYT3pfrmp77Sg==
X-Gm-Gg: AZFdTZcHTKKRGmiY+2Z3McEJy7buLxZOJGzC1NziTAGsM72/pmPJC7vdY1t10jlXc6q
	Lqb/LqGaJlcVcBII3qkcZ6YAt8vwbn8xjgSZBS7d5b1cR12asLrOfDDvgiL7X59qBrj5f9ek7bc
	/eeby6Ysi5hJauLRLlgDq9no4TTnN3YEZiy5+ob0ol/a3JJTH9Ij2wdJ9AhqEdhlBldlpe0ECS0
	OE1Fq0E3i9Od9JlIn23n1BPU8U1auPxurydq6R2b4MzbN67WsG/lt0LeUoAsiU8K+eJYzIh/IPr
	U6vCmPTSVhZO3RgAiCNp8zPSqdUr21/Tp+WKVc1lrmkpXj5/WC1Me/E9MuDvac45wlAR7CCpiZc
	woxr/5Om3oRUIfuZCSD6Mb4G19OJD+zyi1zfS4l1+BaTtNh8SdMvJ2K7nw3CUz0JueO31+oSyZz
	tM2oq0GwxV3MeQeC/AOXHzw6g5iiHHv53ocV8wruZ/frcsOpy7kyg8WHnO5nYBA7olmDEHHsFuS
	XguJiWyY9sULWbQjyXD/sVLk6kI8CnNiF340T1FfkWq6Lbdo+9TUoLvatGn4jazvqo4cGRqVbxE
	2p00Yeq+1cOamh+XXMwsmDEkugD/pbVunxH9H6J+KCTVUG3upt5TMNg5lIUI2xmpo1YThc0EiQQ
	iIQ2j8b3v/GwFhhHXHcK5A8asckFuYOPoXQKfcsGpk7XJZEziePO03KjuWDIXtBsXJfXnyfUcZC
	OlOBZSeI2pUL0jSHWx/ydqiN+MGwk2PY7OliFRllZ20AucZuZcqxpAKeyIZiYNsL+3JOa+PXCzo
	FWviDQTiectqGKFb47iu3Ii+xn7mUkRQKilY8C9qEr55m5nNR22b+bbjKt7G2Qe4TLdHofS3iyU
	eld+f28V79gW
X-Received: by 2002:a05:6402:234d:b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6baeb4ec3a7mr12484014a12.29.1795912235524;
        Sat, 28 Nov 2026 16:30:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:34 -0800 (PST)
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
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 1/9] wifi: ath11k: batch TX completion frees and peer lookups
Date: Sun, 29 Nov 2026 01:30:27 +0100
Message-ID: <20261129003035.214349-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163037_400635_DA1EFB96 
X-CRM114-Status: GOOD (  13.74  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TX completion handler takes base_lock and searches the peer list for
every frame, although consecutive completions mostly belong to one peer,
and it frees each buffer on its own. Carry the peer's station and TX rate
across one completion run and look them up again only when the peer ID
changes. Collect the completed buffers on the status free list and free
them with napi_consume_skb() at the end of the run.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased onto airtime queue limits v7, whose patch 2 returns a frame
whose peer is not found through ath11k_dp_tx_drop(); that call stays, now
after the cached lookup.

 drivers/net/wireless/ath/ath11k/dp_tx.c | 49 ++++++++++++++++++-------
 1 file changed, 35 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index fc3e3cb8f8b29..96e6b9eb5b2d4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -701,9 +701,21 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 	spin_unlock_bh(&ab->base_lock);
 }
 
+/*
+ * State carried across one completion run: consecutive frames mostly belong
+ * to one peer, and the statuses hand their buffers back to be freed in bulk.
+ */
+struct ath11k_dp_tx_compl {
+	struct list_head free;
+	struct ieee80211_sta *sta;
+	struct rate_info rate;
+	u16 peer_id;
+};
+
 static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 				       struct sk_buff *msdu,
-				       struct hal_tx_status *ts)
+				       struct hal_tx_status *ts,
+				       struct ath11k_dp_tx_compl *c)
 {
 	struct ieee80211_tx_status status = {};
 	struct ieee80211_rate_status status_rate = {};
@@ -711,8 +723,6 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	struct ieee80211_tx_info *info;
 	struct ath11k_skb_cb *skb_cb;
 	struct ath11k_peer *peer;
-	struct ath11k_sta *arsta;
-	struct rate_info rate;
 	struct ieee80211_vif *vif;
 	u8 sta_addr[ETH_ALEN];
 	u8 flags;
@@ -787,31 +797,35 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 		ath11k_dp_tx_cache_peer_stats(ar, msdu, ts);
 	}
 
-	spin_lock_bh(&ab->base_lock);
-	peer = ath11k_peer_find_by_id(ab, ts->peer_id);
-	if (!peer || !peer->sta) {
+	if (!c->sta || c->peer_id != ts->peer_id) {
+		spin_lock_bh(&ab->base_lock);
+		peer = ath11k_peer_find_by_id(ab, ts->peer_id);
+		c->sta = peer ? peer->sta : NULL;
+		c->peer_id = ts->peer_id;
+		if (c->sta)
+			c->rate = ath11k_sta_to_arsta(c->sta)->last_txrate;
+		spin_unlock_bh(&ab->base_lock);
+	}
+
+	if (!c->sta) {
 		ath11k_dbg(ab, ATH11K_DBG_DATA,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
 				  msdu);
 		return;
 	}
-	arsta = ath11k_sta_to_arsta(peer->sta);
-	status.sta = peer->sta;
+	status.sta = c->sta;
 	status.skb = msdu;
 	status.info = info;
-	rate = arsta->last_txrate;
+	status.free_list = &c->free;
 
-	status_rate.rate_idx = rate;
+	status_rate.rate_idx = c->rate;
 	status_rate.try_count = 1;
 
 	status.rates = &status_rate;
 	status.n_rates = 1;
 
-	spin_unlock_bh(&ab->base_lock);
-
 	ieee80211_tx_status_ext(ar->hw, &status);
 }
 
@@ -856,6 +870,8 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 	struct sk_buff *msdu;
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
+	struct ath11k_dp_tx_compl c = { .free = LIST_HEAD_INIT(c.free) };
+	struct sk_buff *tmp;
 	unsigned long push = 0;
 	int done = 0;
 	u32 *desc;
@@ -929,7 +945,12 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
 
-		ath11k_dp_tx_complete_msdu(ar, msdu, &ts);
+		ath11k_dp_tx_complete_msdu(ar, msdu, &ts, &c);
+	}
+
+	list_for_each_entry_safe(msdu, tmp, &c.free, list) {
+		skb_list_del_init(msdu);
+		napi_consume_skb(msdu, budget);
 	}
 
 	/* A completion returns the airtime the frame was charged, which is
-- 
2.53.0


