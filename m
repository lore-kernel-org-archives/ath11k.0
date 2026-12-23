Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCB6606A696
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYWfbYuU;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=anl5mcKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=; b=yYWfbYuUnUCnAL
	oZepbx1f988z32esPvJKOBjmdIVzEpu9ovcuf7Vrl1FC3ZTHj66R8ht0CgNQy48ov954wTGZDNgf+
	aSqpmSCi2FmRpmJfjZ7xp6bajNgkPiepVD7mnbX24hJBcVJnOXkMQgBxuHjTy92CnIW95UQOIk4o2
	hZgKaUn21Tco7lWqz1s5vtsXCUMAoQoIiC2Sa6v836PlDIEjqtq3RRqPD/86ZlK/dnXv4t7W067g1
	ik0BD1aktzkF5/zd0korBPfV++cj4/Xa/YgarObk5gnf3lMJKuGLQLZp2SlVzhOWLPfHl67Ktnqy+
	Z45dTkxAeADrEms3bi0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbf-0000000C0pQ-2UyL;
	Wed, 23 Dec 2026 03:01:35 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbX-0000000C0Tk-1TVu
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:33 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c566cf8359cso235776966b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994885; x=1798599685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=anl5mcKGh7nowMbDlHftDl0kArd7pZZ9l56FFV+va4C2T2JNBsvHpjZ0DWEEzFKATV
         ziQU5eCKEjWhe3OqT40Af2MDmJv1s6pZrPRQ2+zwuF/8QbIAkNGCavGYvkD0N7qikRt5
         uEslu1OwissTnIY5IuGsD3w9K7NJMyqPSQKQo2UfAXGOxdnslyWcYCu8YyXMD3R98QZn
         fbGY7J2CJHToUlzM0wAQLnZA1j+u25A3mMok+zwDVdFpPw7FpatKKaJBeek6hL2i2dB3
         sh6bVHQtgBZqYPaTG9l7RyLNuCMus3VHqZq4QfVSSO2yYTLooBZ0TmpzAvlUUoKAUhXu
         vRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994885; x=1798599685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MUE5VsKDv0D64ZEknmmDZqJ/KzGAcCMz+HKiC550K8=;
        b=rkGvDhOgBPN7VK/jElpVPb5TdHyHFv0VZ2Fft/+g3iOGsblCYYv4FsHJU5yBZDPaIU
         X9mmbPBGpuowboxjElB1w8RBxqY/m/osdxtc9hlpgaMpeFDOF4/GBmS7sL1AR1p64vKk
         i1zT0qXmEiHpTWdS0O1/GI7SRmMHz+9LEzUyxYpqVQzA+WnzqkMqa7GwGrIKHaYqz7w8
         ObPNO4M92gUxhhUM1ww5Rm77we0T/2oqRBTFKvW2J+pF9KL1NRMLbCK0F8ZeUbXeTGPx
         Z7INVGmDs1ZQWimVkC8IBovxxXAFO8wOjbN98YR2tfvsbv1HhmZYQqDQqFod2D8xbs9G
         xlxQ==
X-Forwarded-Encrypted: i=1; AL+hErHYfNRNCJQRSrj1WVcqchL6SIJ+u/3etBZidP8ud3w1vermFguReC74USNp5vVzqJkofiz+9Zk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqmvAFPAmqV5AaSt9TTshljZELcaW/LVd7yZgVV0cm80pKSxKv
	Wz5fFpZNo8nagloZDAPySVxGAcgxry9NZEnvyODYcAuELKRsVpNMG5uxiRpEzhtfHw==
X-Gm-Gg: AZFdTZcLpsCz29eNRBgEWBnwPHFjye1up8dLGYD35qPx06eFRYXV6VOC8+KGepHba1b
	WlfcP0Mwrx5KL6eOR+0VKT0qONlf6A29/+sX2twRX8pfj9D0W+sm2a6FauS1FZixRPpZ5ySaUCB
	z73tL/wKeTS5lK7w3te6uFoyu7dosbOi7QBMpCP7FTiuxT8uFEZy80DxrH5Lqs5xO2kFEY85yEj
	XXm6B4TLbnuuG/lZyHCZS5RgBtwX5hJMFCgFf0/JrFR3eJxfTTd7T7un3wc9w76i2HyHGUXkfxf
	jXKS8IKA1BbB7PyBuufIAzuoswkWohqb3cv2oPD2IT4WOKuKzCGy+hW0y0vecqoeuW08TwpG3I+
	Gqq0PC6FcmgNylq2zG7k/xBoQPNAWpxnQ9Ez358eX88bvX8uXVyZm9YhLzakAE6lWbmDETlrTAU
	AIcVCC/VMNaWzBTS+zI6aQEsgkoyFa3S5PNDdy8txTnhDZTF88QqeneZZrQTG4INag4qLc0z/5n
	J0F/PbvJdQJXRMIXyIBff5MnbZL2VIuQP5QLEtbURvItqCQZO1BPCkjUeNEZul+wTW17XDgIG+x
	+Q54ql78Dja97STwQjaKcaOUxLf55Ksr+nY0Zi2kDS1RSUeI8BBspyf6+K7EDLNRTFfkB/zC38a
	LluWUcPRKitnNrel8kHD1Aw1rScpgTpD7/C0Dq0r491DB8H1Jkg+/UpkEMPjZu3JnXquGbuEzNU
	pf5L717Y/QUig+9RlrBo7wJvKmLMEKz6UE/nTXeDlTo5nBBWULB8BUkobfXVbwHPn56beHPzWcb
	ExzI2M4y1pRxDLqeU+u0ELYufYPfh+9NK4RPOVGKPjicu9A81BNd3xTgKdQ2aFCwSGBwpH3VFFY
	XWoMfFoXgLiDgAQe8JFx9l1YIlW18/unpA==
X-Received: by 2002:a17:907:3f04:b0:c59:dbf5:ea21 with SMTP id a640c23a62f3a-c59ea80f02amr254660766b.36.1797994885354;
        Tue, 22 Dec 2026 19:01:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: drop a raw MPDU that comes in several MSDUs
Date: Wed, 23 Dec 2026 04:00:49 +0100
Message-ID: <40712f3d78c1469a90e6b5795491df8336d3ae74.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190127_491324_723BBF38 
X-CRM114-Status: GOOD (  13.50  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With raw decap, ath11k_dp_rx_h_undecap_raw() expects the whole MPDU in one
MSDU. For any other it warns once and returns, but its callers go on and
hand the MSDU to mac80211 with its FCS and crypto trailer, or without an
802.11 header.

Report the failure and drop the frame.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 +++++++++++++++----------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c0f83ca786492..9bb86a1a368b4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2093,26 +2093,26 @@ static void ath11k_dp_rx_h_undecap_nwifi(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
 
-	if (!rxcb->is_first_msdu ||
-	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
-		WARN_ON_ONCE(1);
-		return;
-	}
+	/* A raw MPDU is expected in one MSDU; there is no 802.11 header or
+	 * FCS to strip in a part of one.
+	 */
+	if (WARN_ON_ONCE(!(rxcb->is_first_msdu && rxcb->is_last_msdu)))
+		return -EINVAL;
 
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
@@ -2150,6 +2150,8 @@ static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
 			(void *)msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void *ath11k_dp_rx_h_find_rfc1042(struct ath11k *ar,
@@ -2227,11 +2229,11 @@ static void ath11k_dp_rx_h_undecap_eth(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
-				   struct hal_rx_desc *rx_desc,
-				   enum hal_encrypt_type enctype,
-				   struct ieee80211_rx_status *status,
-				   bool decrypted)
+static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc,
+				  enum hal_encrypt_type enctype,
+				  struct ieee80211_rx_status *status,
+				  bool decrypted)
 {
 	u8 *first_hdr;
 	u8 decap;
@@ -2246,9 +2248,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 					     enctype, status);
 		break;
 	case DP_RX_DECAP_TYPE_RAW:
-		ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
-					   decrypted);
-		break;
+		return ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
+						  decrypted);
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -2272,6 +2273,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* TODO: Handle undecap for these formats */
 		break;
 	}
+
+	return 0;
 }
 
 static struct ath11k_peer *
@@ -2357,6 +2360,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	u8 peer_addr[ETH_ALEN] __aligned(2);
 	u32 err_bitmap;
 	u8 decap;
+	int ret;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
@@ -2426,8 +2430,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       enctype, rx_status, is_decrypted);
+	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				     enctype, rx_status, is_decrypted);
+	if (ret)
+		return ret;
 
 	if (!is_decrypted || fill_crypto_hdr)
 		return 0;
@@ -3442,8 +3448,11 @@ static int ath11k_dp_rx_h_verify_tkip_mic(struct ath11k *ar, struct ath11k_peer
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rxs);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true)) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
 	ieee80211_rx(ar->hw, msdu);
 	return -EINVAL;
 }
@@ -4223,8 +4232,9 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
-	ath11k_dp_rx_h_undecap(ar, msdu, desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, status, false);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
+		return true;
 
 	return false;
 }
-- 
2.53.0


