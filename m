Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BA5606A338
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1+p/jMKC;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yt5swNlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=; b=1+p/jMKCNqwprG
	i9/drGVjHR0NxurfA2VYQnTITBv9961ds6gnbbk51B1oEXUeXtrMzkkPpMDX/okbpiN/C7L0Ni+Me
	soC3CoQ9rkMHoAQfuftV7TdBT5LRt+6yPu3z+g4E3ihixC1druyI7CnpVIPRCF/V0WqMEDLYiz0k9
	e/gH165pFJIRmQQBN9aFB6oNkxC0CLBKYdXGYvizqCwwzNaJwNjLmN+wuDQkqXSESCMZ6adJ2xcpk
	6NNQ8OyWh0Gwi+eZnruRTfsGOWEdneWgMy+vWOngeDSFAlg8I80EfLoR2BS/CuLiaCFltqqoBVdiI
	7m8ZGVQxeLs6a1j/T3+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbA-0000000C02d-2Z1K;
	Wed, 23 Dec 2026 03:01:04 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb8-0000000Bzxh-17NM
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:03 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c566cf8359cso235726766b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994861; x=1798599661; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=yt5swNlxzDJViLgzBiHEPVO2GA0tpv53Xm9q6kOp8ZXTycgKk2qusGLVNhtb3VM84t
         j3azMTdbbsKCADTBVWaSiXT43T2xWybhXu9IisaA9POxj7sGoUtlmlfmZIkPG39ugTE5
         GXCDGvxqWDeSc/+80ST1DtYtzK9YW2uLGd3BZl7Y6mWDmHkjmLp8Gq42+iKhF+Scnzb5
         nl4jgquNRgz2C/4OnGBpSXnMDw8qJEGwFgv9itKnuvgIqjjn+yE+ar/hd36d0j8iBDry
         wvV2+PX/7SCv7D5U8tPy56+qEfjudU1ODr78E35+hMTYvpNu2hIzUbrMF8ArB0CJ9HbU
         Z1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994861; x=1798599661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdLme77Ivx9YGmXCr3WP2+eE7TX2J1QxcaRHSqjWCj4=;
        b=iVQOXpR4WEwinWkOK8lvBDl34fhUKlzqxZg19tjY55k5f8wQRmrvTSLTyfPWFP2CGy
         tKVOqkz6dlY8wZ4N/d9rp4d2X2XPzWStPnisguZCaOzzdSzrpMBTYoT1w8hb3gao5npN
         rHEcE9WXoeDoXmytqQtwezzKt/EmCoFA4+6QPf0c5GPY/TzhKr1QSv87chyp9/khYxIE
         2qC5+7Y/go8htjYhbWitIylAxZrDxYP/+NhY+Iu51tVMu6DrHntYLbeKu9HhilY4ATXL
         jMVdADGMKZz+oAnnFGfxzTGPczShZWMsU3UejAh5KLUb8tZ95f+PK05IupAcBmiMqAQJ
         VRow==
X-Forwarded-Encrypted: i=1; AL+hErHY7g/SGtkYssP3Iy8g6WQkqAVd62eQ2XPf/kKTO9FKSVdsULoQyLNYJepRxzXkzUvP5psSUaA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFX3txl5H+2TNDW8WAEtxSGInEKiYf6jLLigINs4TOxtEpZRrQP
	bftmxt34fr3Fc4hnproZ0ryubFuj8Ey1VZWmRwxZ8gtXcgdvxiuaYTX6IMkrzcXWbg==
X-Gm-Gg: AZFdTZcpnKVsUMFlj9Ah4dJS6pYvkmDEfxfb/2av2A/5LjE5T+y8emV0fVxfuxLU5jH
	tJ25BGvH5KhwYkLJNUrA+KlePh/aiUbAXdG72Y4saAaviTkNetbr4m68aZkKMkDDq537n5kpLeK
	rShv1gLJ4McxoxvN0wLG9idG15TOYO4mur2biriVUs5KVluIcxurYSHlvA1ul3lOmSVwZ+2vPlB
	OyxtnPPXWoAyKYYmIGzZkZRiglXX6XMQmmZvAE31mqz8priKz5kRHwmDz5fXMVRLa6YvHMWS382
	uWePWcLvF33T8A8/jwbdthOPshWtsEWDuSxiuBzaAUq1HF9rU0bFUN2gwzy3s1fp3db0yXkvcsw
	94m0rOzHoREh2H+dVgt8AcOSfnklN70qWIyJjggAFM99bXwAzPosburzyV9GQDtGaefZDgRNgRA
	7VlFFzVnSOVQ12P/R1InZD9ah/kFoZyIzSmGoPMaViSSNmiWoiJztB7zk/yGRCFX5vt2+RkSv/4
	25h30eH0PqFfCwZW/zHUiro53GVRpUId9BNXoJ5Qy92r3MuZ4YbuabzlLP4S6b+2TKueR8JPDN8
	dDG9W9p2bXsxjFW0NDlHeS0sUEXdB6756lV0xHCG5q8JZ71sNV1/YnNhD3/pHRhuvBNN3bwgqJh
	Q71kBxe+B6/7f4Jv1JkbIImvIbundZvo716DQPGagYV2EP0OPqL2HH2Uij/YdGi6vcFyqH5sRP9
	ryXnmA/ZCUhIu8pw3w7r78IlADbao7gXgg58CSXnHJnQ0jbJhDXTYEO42HHI3xJDz5B7JK/xs6A
	TX8UqLze89EoccFZEKG7whGLbc3DO2WhjWee02c1Uaf/KazUYbPz3IqvF5uQteposstwHbBbnUR
	ZURGoONSPaITRopiWKmrNRUezb9jSZiJTg==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr279723866b.1.1797994860581;
        Tue, 22 Dec 2026 19:01:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:59 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 03/15] wifi: ath11k: drop decapped frames with a source other than the station
Date: Wed, 23 Dec 2026 04:00:37 +0100
Message-ID: <17001b3b6693f90fc782564b3f0a19d776f45c8a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190102_574823_15B244DA 
X-CRM114-Status: GOOD (  23.14  )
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

With Ethernet decap (frame_mode=2) ath11k does not compare the source
address of a received MSDU with the station that sent it. The firmware
passes the fourth address of a 4-address frame through as that source, also
for a station the AP has not set up for 4-address use. Such a station can
send under any address, and a bridge on the AP learns that address on the
Wi-Fi port. mac80211 makes this check only for the A-MSDU subframes it
splits itself.

On an AP vdev, drop a frame whose source is not the address of the station,
unless the station uses four addresses.

hostapd sets up a WDS station when mac80211 reports a 4-address frame of
it. Hand that frame to mac80211 with its 802.11 header: on an AP interface
mac80211 reports and drops it. ath12k does the same.

Compare the address after base_lock is dropped, because it is the first
read of the payload and TX completions take the same lock. The RX and TX
paths do not hold the lock use_4addr_set is written under, use READ_ONCE()
and WRITE_ONCE() for it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 90 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 +-
 4 files changed, 83 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..23ac48920c442 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -131,6 +131,8 @@ struct ath11k_skb_rxcb {
 	bool is_continuation;
 	bool is_mcbc;
 	bool is_eapol;
+	/* converted back to an 802.11 frame */
+	bool eth_native;
 	struct hal_rx_desc *rx_desc;
 	u8 err_rel_src;
 	u8 err_code;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index e31cb1099d260..c5ba68a233522 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2243,7 +2243,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* PN for mcast packets will be validated in mac80211;
 		 * remove eth header and add 802.11 header.
 		 */
-		if (ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted)
+		if ((ATH11K_SKB_RXCB(msdu)->is_mcbc && decrypted) ||
+		    ATH11K_SKB_RXCB(msdu)->eth_native)
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
 		break;
@@ -2275,24 +2276,73 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * The hardware takes the source of an Ethernet-decapped frame from address 4
+ * of a four-address frame, which a station can send although the access point
+ * did not set it up for four addresses.
+ */
+static bool ath11k_dp_rx_h_peer_is_3addr_sta(struct ath11k_base *ab,
+					     struct ath11k_peer *peer)
+{
+	struct ath11k_sta *arsta;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (!peer->sta)
+		return false;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+
+	return arsta->arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+	       !READ_ONCE(arsta->use_4addr_set);
+}
+
+static bool ath11k_dp_rx_h_eth_sa_valid(struct sk_buff *msdu, const u8 *addr)
+{
+	struct ethhdr *eth = (struct ethhdr *)msdu->data;
+
+	return msdu->len >= ETH_HLEN && ether_addr_equal(eth->h_source, addr);
+}
+
+/*
+ * Only the descriptor of the first MSDU of an MPDU holds the 802.11 header. In
+ * the others the sender decides what is in its place.
+ */
+static bool ath11k_dp_rx_h_has_a4(struct ath11k_base *ab, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc)
+{
+	struct ieee80211_hdr *hdr;
+
+	if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+		return false;
+
+	hdr = (struct ieee80211_hdr *)ath11k_dp_rx_h_80211_hdr(ab, rx_desc);
+
+	return ieee80211_has_a4(hdr->frame_control);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool check_sa = false;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
 	struct ath11k_peer *peer;
 	struct rx_attention *rx_attention;
+	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
+	u8 decap;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
 	fill_crypto_hdr = ath11k_dp_rx_h_attn_is_mcbc(ar->ab, rx_desc);
 	rxcb->is_mcbc = fill_crypto_hdr;
+	decap = ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc);
 
 	if (rxcb->is_mcbc) {
 		rxcb->peer_id = ath11k_dp_rx_h_mpdu_start_peer_id(ar->ab, rx_desc);
@@ -2306,11 +2356,24 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX &&
+		    ath11k_dp_rx_h_peer_is_3addr_sta(ar->ab, peer)) {
+			ether_addr_copy(peer_addr, peer->addr);
+			check_sa = true;
+		}
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	/* The payload is not in the cache yet: read it without base_lock */
+	if (check_sa && !ath11k_dp_rx_h_eth_sa_valid(msdu, peer_addr)) {
+		if (!ath11k_dp_rx_h_has_a4(ar->ab, msdu, rx_desc))
+			return -EINVAL;
+		/* mac80211 reports it to hostapd before it drops it */
+		rxcb->eth_native = true;
+	}
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2344,13 +2407,14 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
-	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
-	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
+	if (decap != DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2487,6 +2551,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
+	bool eth_native = rxcb->eth_native;
 
 	if (status->encoding == RX_ENC_HE &&
 	    !(status->flag & RX_FLAG_RADIOTAP_HE) &&
@@ -2543,7 +2608,7 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	 * eapol packets are sent in slow path.
 	 */
 	if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && !is_eapol &&
-	    !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
+	    !eth_native && !(is_mcbc && rx_status->flag & RX_FLAG_DECRYPTED))
 		rx_status->flag |= RX_FLAG_8023;
 
 	ieee80211_rx_napi(ar->hw, pubsta ? &pubsta->deflink : NULL, msdu, napi);
@@ -2648,7 +2713,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4040,7 +4107,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..3e8e419b8f799 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -144,7 +144,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
 	    is_multicast_ether_addr(hdr->addr3) && arsta &&
-	    arsta->use_4addr_set) {
+	    READ_ONCE(arsta->use_4addr_set)) {
 		ti.meta_data_flags = arsta->tcl_metadata;
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
 	} else {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..558c2cf6646e3 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5319,7 +5319,7 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 
 	if (enabled && !arsta->use_4addr_set) {
 		ieee80211_queue_work(ar->hw, &arsta->set_4addr_wk);
-		arsta->use_4addr_set = true;
+		WRITE_ONCE(arsta->use_4addr_set, true);
 	}
 }
 
-- 
2.53.0


