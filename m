Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A894360A260F
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V3F08R+b;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ebHzywz4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=; b=V3F08R+bYlPzRx
	RNU7cbLSZvCJ/sFXBcV4p/uusQ3M4s79HPjyOaTsaBnyGkcyOAeQMdIgKTuzXMnfrZsV2HM3oUdZO
	dCeE/ISo35D2IUaxbYJM7gl+xAUaM/IfxmKRGolXfFNIchqJBc7MhSR2rYK7Oin1GfX6Fu+QBzSuf
	1L5xDLP9sWpsZSLOMixQ96pnMcNHpxRsIFZpBn8ZcvPUrlMkDH/L5otNLkstwta4HBCraZd9/SZr3
	B4LKCovLxmkuZk5Fln116SMRmQdxEaupztXxPyKR6JOblmb5zU2gnk/wIgeOlnCLf8y7hypXk3TIa
	bEFt6pxj1nSQ46Www/ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8u-00000004meC-11Zg;
	Mon, 07 Dec 2026 07:28:12 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8q-00000004mY0-0zhg
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:10 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5552e47aa3so94360566b.3
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628487; x=1797233287; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=ebHzywz4kzS4yr6zHPxJIHnimxRxYz6AFfZwqLrJjAnDJmL6GdKyAuwYD8lAZNwlBx
         6oItJ9W/nkRTNwva1RxTEmW6RfbxxBkTsTs1u+Lvf2txgMKqqe5O4M28qIfF6fCJGwQT
         IhXx5fSnulmPUKQDx6ZajBJcGiA5oI0sLO7disRFZseiRjW9UEwqcXK/W3jalZxPGEs5
         bz/tYEBSuyBfxqRezO/ndfLsKmgZ1lDRWmLbHCSdb2kOf/BUxpTOMHz7wfRXww1UF3t7
         VEk3bD879GR3INo0dDZIh8kphfOZqvnnd5sek2JmEVyjujp8aT8CtMytrJw1tqk65FxJ
         tcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628487; x=1797233287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgdFYWvexpQVr+32wKLQEIIWSeBW2AqO5fIqBX3twco=;
        b=eXm0T9+gmzGSG7ns6Ztg/RhGxoWMJtUOjegYnXkj4BfUM6hkj8btmLKwKAPafHs6wB
         Z9HC/ipmna80FkFlLJjsATf01K8q51i1XNK//qU1WdJomuT8sBAcomCGZNyh3uCzlVwh
         o3PWrmAIS3Wcq1dzeJx+z7HQCUnJvAhysN+R+uOSE4Ng2nAOdicUbnqay/T+k8P54sA3
         fgbPO0fgUk4WUSdn3J2s77UgqyFu7DDMuiwoZ5m0RtlCulnjuhu9EacwIp2NhYBAx5w2
         HL80awzOU9aUCmodeRcEemETHxum9/anYeZjv9kV7pcprTiz3DNH9eahRlruMDkoc8e7
         6stg==
X-Gm-Message-State: APuU4Z8n/vnXXhuErzLcb5J7Tjw03OIuMX/4TvR6zz2mCMwt9bVa1GBE
	5eYgQdl6gcRg3dXfHgfQxKLrHqxvX9et9t9t/MMH+k0UjCeMc5GJGrOGoHh7Ia0J3Q==
X-Gm-Gg: AZFdTZcGe5HD1V4KxEA+8DXSRcvddTGMyjh1Se2oz1L1Rm69TWLvNv8l2bZMMlJMXWA
	uUfKcestMid2on1PLH66nltMd3RlyULiHFs/S6zVvTOo1JKMk7wEXLhqt8PdjH0mBZ12FByvT0r
	uJg7a13jwCJvFPvp5EY5wEzVQQByxHvGMkD351IDWms/FkVSUPb9sMUd1nqbWhVoUyxETMsoE5y
	mMKol5zcr5dGlm5EBoOM3ItMDnyFhbOpYeafP5I/KuLxgCKrjx+LiM+pO8cac5RDLNu+LOZPJsq
	jjLemGzzhSYgbgpWViQkt8eAUUHv/i/wZ4gpZgBz3qZS3HYSijn+xS+PM+YCbjJr3eDTu9g+Wc/
	RFd8S54djDhGP9JQd8H8slBAt0wW6vHLmWVBBRYyg1LBe4aNOOtCb0+/mRAMJ5kWNurH6Y2Ww2d
	WQowvN8QJxpywhGR9hPmEKQk6RMSc2Gbkv2l12BUH1PQALugXeOejDOQahjqB1EPQM+CZ8l7Ywa
	p5kPTG9mdExBPSBMugLJa5xxqSMe4n2afKFCK6dEwLvOQ13MfHphoGx2T4o7wDzBejI6LOMgxsT
	ks9soC0+wqbn8hv7y+LHCvBWbQ897NX8WRtzacUF5DSAaV9e41whFZrDVT5dPEIcz0apJqQNIdO
	mdS3EozyNmQf362eHg2DRKRkKi6Cf+EGrGt561UTHO+tPgdUWsEVjok9wqPm0gq+oPde1bk8+I2
	Xdvujqwv1dJ76VsWDqNl2N+8jt1kXgz+goQSlhQM6yEtH17aX2kMOuQPDj/yuxXHvx4JTVJRux2
	sMY2FdvT9LdRgOYEzPaj4q99eHvgch2hFVzJ4MaRSyoAyP6/aes3K4xO3AVJEN/nPdm0exr5Ukh
	ot2U316EMbusWeE2hkRUV26n2hnfNQjFus3PavhxrVk=
X-Received: by 2002:a17:907:3e1a:b0:c52:1ac1:9cbb with SMTP id a640c23a62f3a-c526185ac21mr547389766b.0.1796628486671;
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 07/10] wifi: ath11k: look the peer of a received MSDU up once
Date: Mon,  7 Dec 2026 08:27:48 +0100
Message-ID: <20261207072751.1536114-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232808_329346_328FCC31 
X-CRM114-Status: GOOD (  18.30  )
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

ath11k_dp_rx_h_mpdu() looks up the peer of each MSDU by its peer id in the
rhashtable, under base_lock, for the cipher, and
ath11k_dp_rx_deliver_msdu() looks it up again for the station it hands to
mac80211, under a second hold of the lock. In a profile of bridged uplink
at 900 Mbit/s (IPQ8074, one run) the lookup and its hash take 1.7 % of
all samples (ath11k_peer_find_by_id() 1.12 %, rhashtable_jhash2()
0.62 %).

Keep the station ath11k_dp_rx_h_mpdu() found in the frame's control
block, and have ath11k_dp_rx_deliver_msdu() take it from there. mac80211
then gets the station of the peer whose cipher the frame was handled
with, where two lookups could find different peers if the peer table
changed between them. The station is used after the lock and in the same
NAPI poll, as ath11k_dp_rx_deliver_msdu() used the station of its own
lookup after the lock. A frame that does not pass ath11k_dp_rx_h_mpdu(),
from the monitor and error paths, still looks its peer up; the mark is
cleared where those frames are reaped and when it is read. For a
frame that takes the station from its control block, the debug message
prints the station's address.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4 12/14: a frame whose peer is still looked
up here prints the peer address copied under base_lock.

 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 +++++++++++++++++++------
 2 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..4eb40e674c14d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* sta holds the station of the peer ath11k_dp_rx_h_mpdu() found */
+	bool sta_valid;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
@@ -140,6 +142,7 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	struct ieee80211_sta *sta;
 };
 
 enum ath11k_hw_rev {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 06d6bfe15f784..f112a6613081c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2583,6 +2583,14 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+	/*
+	 * For ath11k_dp_rx_deliver_msdu(): the station of the peer whose
+	 * cipher the frame is handled with, from the same hold of the lock.
+	 */
+	BUILD_BUG_ON(sizeof(struct ath11k_skb_rxcb) >
+		     sizeof_field(struct sk_buff, cb));
+	rxcb->sta = peer ? peer->sta : NULL;
+	rxcb->sta_valid = true;
 	if (peer) {
 		if (rxcb->is_mcbc)
 			enctype = peer->sec_type_grp;
@@ -2796,17 +2804,29 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	if (!(status->flag & RX_FLAG_ONLY_MONITOR))
 		decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rxcb->rx_desc);
 
-	spin_lock_bh(&ar->ab->base_lock);
-	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer) {
-		pubsta = peer->sta;
-		/* the peer may be freed once base_lock is dropped */
-		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
-			memcpy(peer_addr, peer->addr, ETH_ALEN);
-			addr = peer_addr;
+	/*
+	 * The station ath11k_dp_rx_h_mpdu() found for the frame, if it ran,
+	 * so that mac80211 gets the station whose cipher the frame was
+	 * handled with.
+	 */
+	if (rxcb->sta_valid) {
+		rxcb->sta_valid = false;
+		pubsta = rxcb->sta;
+		if (pubsta)
+			addr = pubsta->addr;
+	} else {
+		spin_lock_bh(&ar->ab->base_lock);
+		peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
+		if (peer) {
+			pubsta = peer->sta;
+			/* the peer may be freed once base_lock is dropped */
+			if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+				memcpy(peer_addr, peer->addr, ETH_ALEN);
+				addr = peer_addr;
+			}
 		}
+		spin_unlock_bh(&ar->ab->base_lock);
 	}
-	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
@@ -3168,6 +3188,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->is_first_msdu = !!(desc->rx_msdu_info.info0 &
 					 RX_MSDU_DESC_INFO0_FIRST_MSDU_IN_MPDU);
 		rxcb->is_last_msdu = !!(desc->rx_msdu_info.info0 &
@@ -4664,6 +4685,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 			continue;
 		}
 
+		rxcb->sta_valid = false;
 		rxcb->err_rel_src = err_info.err_rel_src;
 		rxcb->err_code = err_info.err_code;
 		rxcb->rx_desc = (struct hal_rx_desc *)msdu->data;
@@ -5574,6 +5596,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 		rxs->flag |= RX_FLAG_ONLY_MONITOR;
 		ath11k_update_radiotap(ar, ppduinfo, mon_skb, rxs);
 
+		ATH11K_SKB_RXCB(mon_skb)->sta_valid = false;
 		ath11k_dp_rx_deliver_msdu(ar, napi, mon_skb, rxs);
 		mon_skb = skb_next;
 	} while (mon_skb);
-- 
2.53.0


