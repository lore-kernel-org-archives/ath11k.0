Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C35B606A68C
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 03:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wlXDa7ht;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZEg8MYF7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=; b=wlXDa7htqb3uwO
	1g8bpZrHIFWZXNdFyS15kBqoSGz9tYJkf5scyAGbgPuPfBXNYxo6U9dR87C1RpeJ2jobvNlbvQ6nL
	3vGKBsPvHCrdq/T964MjGGDfM8mvN69Q0dETEdD4qEOheWnVeme43ep6EVZx6v1TnvMCDg1eEQPk8
	oM//8H+u97WNzK5eINnw4j01i7ObFcvGOHioIQWtGZ7he2NHtNKonuWwSRP7w8GxEBgF60noklO3A
	M/Hu5V7eNyQFdAreJBAlt9mGDYdgYHeOX9VCCDqD57EF48PH39XdGteNTuH1bzHQlYaTpioAYNvHE
	ECkfw0dicfkGYLtonUGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzf-00000004Uan-2NTj;
	Mon, 07 Dec 2026 03:02:23 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzb-00000004UZa-3xzo
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 03:02:22 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55410acdb0so166371166b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 19:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612537; x=1797217337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=;
        b=ZEg8MYF7TTXCQG+UzhitZOMvxhJz/zWCXIAPZj7c93HZnMaAQqnf2V5rafOoaovn6n
         cmGA4f4t1njeamwkssfCIURtxXe7+xFGwx2EUp7XiKdu0YGwxPG2iBPM/DHWNVxxJeiZ
         tfUEt3A4aFSQPrLd6GHwX8219WVrOTkoyjttCeERJ7cEBoFSR/v8Ri9Hwi/g9uqod+ed
         evAhQsC9AHA4cN2zC8hZwwKFg/DZJtGe1Yi39nHRp/v7YazBgF7iVRI+GwpzylOxqbvw
         thXcKnM9a9TENf4bLznkj+u9HF2XITYKh6hQkN6VxJ5eUYLKeDpuVUCqbRbY05YerEFp
         mvyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612537; x=1797217337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=;
        b=KyEuC3nQQDOK2yeGIs1peSxdcZIl1J9SXZovJmJEFXAsHv8RwEzLGTvuAFXBvMv2gX
         x+c/dX0NW6J4Th7tPkT0s2HMifl48KunrIBTgYfx18QlZLhQrzOJvaDlv0l2yl5JkRSe
         nKv0HCJiXKyOtsxfBc6C96d4Avp5AwhislHdHIGuQ2KzXCCXoc1ecqALjGYIbpOBGEVQ
         krR4ftkuDfYtgaeK2P0leq/eSdGr9sCgUul/HrzagdDYtXu1D4BmgcBXvbvEbdB2D3v4
         Ox50ffdyTPiWwWSQHqkTg2EGvBiWz+P6rmIFBfAdX0K1j2SyxzRcXBK8hHlBWc1pls/9
         dWjg==
X-Forwarded-Encrypted: i=1; AL+hErFSbQri+5JRqAksQKL29fHh64R2VFTdNyN1lstblYsN8KcPhdPSFn15ohXbQ3uZKtc+itLYB0s=@lists.infradead.org
X-Gm-Message-State: APuU4Z8BlHOhzLoQgBKSLvw0NtHnIuqATQAvLuZMy2Rjv9QjxY5b8MuH
	lew4hrvG19raPdOeDq5Pjy9sFESMVlCLgyRrk19hyzy3YJKqy6hR6V0+850xrM1lLw==
X-Gm-Gg: AZFdTZda1qv6PgB33GG6wpNlG5LKNTRcckK6YJxABspEhfmIL4wnNLIuoaw5jDRrbK8
	oA4qBeb+PYPHwzMJ3if2wOzV+lZvREiNyaNygfwCXytpyhuPDxInEMo4wfOyC9GqCXG1XyCCpUb
	2EVp0gtVtKapa0LxsIlGHHbOMcAMLsv4BKqtfbgAdgygeynlDU/XEhaKFn+hKTskRj6bcFKSTa6
	eKGrg4F3ZWBSgEN/1pg2iIcijBWR29pak9eVkNQvGcIxUL/TPvtxNQFafZBX9zHXcTEQkNHw6xW
	uCYylv5FFUXnUd7MyF2GsxOlBJuj/vRLderTCjYBlkOZvhXM6Wkff4Lzj+mxha6pQ4XuAUm3qeu
	h4iK2YBOrIgSEI749CFPQT9vrFlfWB/IbM7zAU771/LRfarzsY09CZPQyzJAU6dsQRkQckjjT9R
	YD1lkbrlOT5g/SJ2ij36HYqIS0KOBR9+B7I/ydsRwR/TJ4vblX9gwPZwwtTGEUYDzUPYLGqvgat
	DQf9zzmECy/ReUy8N+ZpBuJAOGsyo/ag+dj0owgE0+IvI5oDWJQmME+xf1Sj63p5XdN0RdtvrrA
	eVji3En3iVe8F+3JfqbMSLmSc8gn+lqc2WtZaT/eKjGOIn5jPeVKOL/DMYSX4vUAWROgcELAUwK
	iCgnC6povik/vGtC3jsDRew5uUvTdxzMlwtTQlkWzljLCe7AiTJjzQVCQspzRfEBkCGZyNuqkNu
	spUD84ACbE1rARBWK+tY7mF35saeBwDg3jWoTPoUuoy5A7+CLJZEM0QVkEXdJFzIppIPWaaIbGK
	a0mAj0euAMFttEzdXVqLVAYk6FaDQ1ipybBHU6mnaTmM9K+Tlm2b4Z5lmrI2Zj2kEH/5Dq28LHf
	UzFRa6+lXtQ=
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id a640c23a62f3a-c5261a3b3d3mr478210666b.7.1796612537206;
        Sun, 06 Dec 2026 19:02:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:16 -0800 (PST)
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
Subject: [PATCH ath-next v3 1/9] wifi: ath11k: batch TX completion frees and peer lookups
Date: Mon,  7 Dec 2026 04:02:05 +0100
Message-ID: <20261207030213.849855-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190220_564210_86D19BB0 
X-CRM114-Status: GOOD (  13.51  )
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

The TX completion handler takes base_lock and searches the peer list for
every frame, although consecutive completions mostly belong to one peer,
and it frees each buffer on its own. Carry the peer's station and TX rate
across one completion run and look them up again only when the peer ID
changes. Collect the completed buffers on the status free list and free
them with napi_consume_skb() at the end of the run.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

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


