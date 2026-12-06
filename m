Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EE660A3818
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UhDo3Ixe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GbTBlAXL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=; b=UhDo3IxeDGFkYf
	9xzQoM2QZIDLWDPykainextqcI1FAtHUhxYqP+p0es0eiYWzeG1A1VjCreKFTSLi6Qe2jJHXHIXI+
	b8nPV3UXF2WK1Pn2j3GZRjYaPo/ZrNkwloMxrv83EUK567kwaNIptTfJBseUJJe2qRVhkPZQHe9DJ
	K9RiDKXX3m8dXWWTe4CNx5MzW3r4a0cPW3T423aAHc7euqvbR5jWUf49BBdaWuGey9Wyyp0IhvWru
	CboQCQgIzUPSwiNglHvm5xiHxfKK+/X2fZcRNgXjWqC1k4GC9QP22X+r4YWATT+i+5+TxdYFq0alO
	Z0ZVN6J9mcSRGAr096bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLf-00000003lWG-1vIC;
	Sun, 06 Dec 2026 16:44:27 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLa-00000003lL7-00Ad
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:24 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso3025426a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575460; x=1797180260; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=GbTBlAXLWPkRkngRUi3x+zT81dcYR/dOADqHukjBLzYuhNHcqTlGKj7O/KgSS0uWgP
         tegymPMFzSs2xUVGrdIGDms2IWPuUCWCzXsF0WRf25ygTjdSmRYh3haIj2gjOHBfhscm
         xB+Svq28VFBpleI/HeJtNXpePh83b+HaTmg62Vdj7FjYlisKcVw2csObCvJPVCS3e8lR
         BS2QPWQOILjy2aDWAp2kQ+XN+2OaEC56G5cx6Etr+aLVPQpLntoCroEwbqr+UuRN+l4O
         jVe+RvnOY0VC1hPuN75Vm2BY63s7Cn8iPPkEOPcnzSzGf879h3rwO0HLYUtUrsDwQFRX
         VurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575460; x=1797180260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=jvTtp8AaV+2Hdy1zmUcb6tVgC3S+cTK4G4F5VNV6KDKIEAeShxdOPpM3WD/F/R1QyY
         ItV9pWvA0R+JNuB67fT3WKaflcUSjNFw/4Qj6nKZ8iA5fWlryaIUoQRECMCvhIiAgG0F
         GUUo2qCh003KkuHCGDRVcoYas14xA8a9971q1BSALlakhGmw7Y8CGXEmZBB6VohE7cfw
         5uEZYfgMZoloowPA4sFqm9aWO8JclcHKXBuGuFQjzSZiml8NKJ6Hul57oV6MMQPHT7IK
         IaN6CNOvDqVtwvwJZO0ds5zxxBxnOLsGxNLICCR0qLqvNTqQf9y+rYPurRmpU7nXxfjL
         VC0g==
X-Forwarded-Encrypted: i=1; AL+hErETdcTKK6SDVx4E8k3bxBCOArEnmus37U0VZ4yTYPsYBxFGhw01F6CEDuiFWa+ycDuceVq3svU=@lists.infradead.org
X-Gm-Message-State: AB4q+uG+ZKggn0+M8Sna/ZC5gbXQI0WT3gFqPw+lvMrmDE6IZLxsZ/P+
	1USiM07zVmA4FfgWhfaHDviUZkBGWEVq20DYe8fdPj7DhaBTAmeF4gFdHtM9iXcfOg==
X-Gm-Gg: AZFdTZcpF/WaGdNAPpOb2d0fWKnyZ85FBWg0VhH/J4iD7SIQDbLPJWfI+8FnKxOFL3C
	l+o9gewM72MD0luVrKjekyvo3SHQoT1vJyZSUT8eeW1ODrwoBZgqPmm1+IqsZgwKY5KWl1tY0kT
	BypR9KZ0N/BkFjcRsEvqfC08GwG7s701eT4ktWM61fZxQFpSEhYI+NSex4LHzYDrO1COrY1mqxQ
	t7ueMbRI0HkZwPNFE97Sxrh5uyXjAwo8YX1c1Dl9FZb1HXC10o9rpsrLqn1VgcDCPgWkRNb/B33
	IzNQsQSDTOGwaGazNVYSShQ6JYXSPzKx2YiNuv19WCQ8b10dyMbAMIlI1CpXvLagBLC3ezI7BYS
	ciYsseg5tx9WObc1tyWAqcZsUGUZd54egZ7O5Up0A3IpmRRPVRxpA3Wn5/JqQpx8zN6Pi6MGEc1
	kKR9J/qlshgNs+vUMVDUiEki++AGQOWQ3JsIOCZiLxSHHFGkDR33WEWQZzLaYxW9cOrfRVYvyhX
	F0ZidEdJojWo8p56/ni02zaPbCfsncb5YoiLmLQkxYaOo8nuVqQuhX23SXuZ9gt3A2dW1Ro1f56
	Lyy6MNIypmCaRjZQNd6qf5lJE9oy5cIHCLxrqRiYDdTPtW93yj7QYfG5GmEK8Q4PZ0SZwdDX/eM
	XH+sU69LHRMTB9wAxVDK0QKBJTEoTLFtYoS04b+Ui4cjRav7iAa07QDLw5cmE8WMOeWCYHUrNnV
	mQX1DkEjoltXWb/Xa1l7BA1S/Naq8uIlEOAQIsE8X9UufaIMn7qddyPE7BwwKp9Gl/VT62+/yID
	jXKRRruQYRpVEt3C0oxJPXDq9dqqlsqwLmU4amavbmK9t4YiPoOLOwr6t2PM807oHiBW1VTAkLt
	Zjiy/GBMtOWzrgYMDkRVd9rkelL6gqBS1bThFNf97+U=
X-Received: by 2002:a05:6402:4517:b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6bcc1d20301mr4894233a12.34.1796575459393;
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:18 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 03/14] wifi: ath11k: drop decapped frames with a source other than the station
Date: Sun,  6 Dec 2026 17:44:01 +0100
Message-ID: <20261206164412.2654357-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084422_167610_BA22D699 
X-CRM114-Status: GOOD (  18.09  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With Ethernet decap (frame_mode=2), ath11k hands mac80211 the Ethernet
source address of a decapped MSDU without comparing it with the address
of the station that sent it. ieee80211_rx_8023() delivers the frame
under that source, and for EAPOL and decrypted group frames
ath11k_dp_rx_h_undecap_eth() writes it into the 802.11 header it
rebuilds. mac80211 compares the source with the station only for the
A-MSDU subframes it deaggregates itself (check_sa in
__ieee80211_rx_h_amsdu()).

On IPQ8074 hw2.0 with firmware WLAN.HK.2.12-01460, the firmware passes
the fourth address of a 4-address data frame through as the Ethernet
source, also from a station the AP has not set up for 4-address use. A
station associated to the AP can therefore turn on 4-address mode on
its own side and send frames under any source address, and a bridge on
the AP learns that address on the Wi-Fi port. An ath10k station sent
200 broadcasts with a forged source this way, and all 200 reached the
AP's bridge.

On an AP vdev, drop an Ethernet II frame from a peer that does not use
four addresses when its source is not the peer's address. Frames of a
4-address station keep their path, as do frames on a station vdev,
whose sources are the hosts behind the access point.
ath11k_dp_rx_h_mpdu() looks the peer up under base_lock already; it now
returns an error for such a frame and both callers free it. ath12k
already hands such 4-address frames to mac80211 as 802.11 frames
(ath12k_dp_rx_h_undecap()), and mac80211 drops them on an AP interface.

Found by an LLM review (Claude) of the code; the trigger above was
then reproduced on hardware.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 ++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a2c359cc8e927..516856c531a98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2291,13 +2291,47 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * With Ethernet decap the hardware takes the source address from the frame,
+ * for a four-address frame from address 4, which a station can send although
+ * the access point did not set it up for four addresses, and mac80211's 802.3
+ * path and ath11k_dp_rx_h_undecap_eth() take it as the address of the station.
+ * An access point takes no other source from a station that does not use four
+ * addresses.
+ */
+static bool ath11k_dp_rx_h_eth_sa_valid(struct ath11k_base *ab,
+					struct ath11k_peer *peer,
+					struct hal_rx_desc *rx_desc,
+					struct sk_buff *msdu)
+{
+	struct ath11k_sta *arsta;
+	struct ethhdr *eth;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (ath11k_dp_rx_h_msdu_start_decap_type(ab, rx_desc) !=
+	    DP_RX_DECAP_TYPE_ETHERNET2_DIX || !peer->sta)
+		return true;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+	if (arsta->arvif->vdev_type != WMI_VDEV_TYPE_AP || arsta->use_4addr_set)
+		return true;
+
+	if (msdu->len < ETH_HLEN)
+		return false;
+
+	eth = (struct ethhdr *)msdu->data;
+	return ether_addr_equal(eth->h_source, peer->addr);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool sa_valid = true;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
@@ -2322,11 +2356,16 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		sa_valid = ath11k_dp_rx_h_eth_sa_valid(ar->ab, peer, rx_desc,
+						       msdu);
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	if (!sa_valid)
+		return -EINVAL;
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2360,13 +2399,15 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
 	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
 	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2664,7 +2705,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4056,7 +4099,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
-- 
2.53.0


