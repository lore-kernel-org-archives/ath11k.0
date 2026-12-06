Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B34C606A333
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k+DwVTll;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=LeWp10f+;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BSORZuVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=; b=k+DwVTllz4Aml0
	6W0x4w5IJucg4iy5+HK0DgVxRc+MBboBqZ9pqarfW876FLXcpA8wmPDlK0ZZsFdh4M9o6gwiNGPSx
	S8x0Fles3JGkOkrrTkn3cxBXe1/6LPhtpcBH+rWkmXfdweGYYl7iADdoVfWY6ndRHM4uLAShHk00b
	r7Jh1SuA5nq+/WjCMTgN8Qw5QfJGzve837qm8GUOVgM1N6MbPKONWsGAypCCkSTrkua/0Hmwe0I0K
	td3owh3PBMlTSUDSwTkXMJIA84P/BVosHaZ4xA8gOmJ57MUeajUvsR0OrgAwat0+nxOWo2DGCJaa8
	I+ihgJ0n5GNuWQUAb2GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFM5-00000003mfH-3Mfp;
	Sun, 06 Dec 2026 16:44:53 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLu-00000003m9d-31FE
	for ath11k@bombadil.infradead.org;
	Sun, 06 Dec 2026 16:44:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=; b=LeWp10f+xhQPoxZaUN9FHf2vfR
	oFji1g3PAFQMJs/UWt0HbAQUq0Jt1Zxm3Kxcssxnn5ua4rH7cmOgneb3eB+bRtY7brDbyXFg01urr
	yzDmZuGUXbAoe6o3m827AmfSqVhKgw1T0EHhbulhiO7crdDMCzXeOtwfZlrw3wNQprzup9GJWVHcR
	vz6n72P2CsmnNxlrKFkqkFIFegjP3yNqqtdupftaAL/g1xn7JQdxkOSFs6R7GXAax7G8NStnAEI7C
	LHyaTJI5SGks43/esjzpOBVKmdjPiHSfydb4Vw12NX+euFStgksrxOGXLLo2x1QNWEgYBwZUcKD3D
	xW4+puuQ==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000008xM8-3V9T
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:41 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3185012a12.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575475; x=1797180275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=;
        b=BSORZuVCqATPO8f3OtqSTzXDb2qvyYSQqcdiurLky00VtK3/hFRr3DJtoIWVgU1RHZ
         csRDgQCZacvkfjejyi6BuK5yX57IGLVce/n/ra3d4/l1GF/AkLWR6AddmjqQu2Vd2wtw
         KI1IHj+RLoAFc7pP3eud6r6W4IiumRORD6pARxj1YL+uJgP299ZUwmd2MGNyHKchMBEp
         wXuh2TTZ2v/ioDMtWx6HRYEiONTJGBTBR+l+y1O5gMhZum0xUuxJnSKBjhhyHOoB24Js
         YNmJcC6XYVLzbVJHWT1qKuoDswtcdenIpaoeB2LzrmnkhT5rHmlnTGMG1WgTV1oKrhsD
         Puag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575475; x=1797180275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=;
        b=zAuz8iRyNOt34CCmZPAamULrgKhxVaeDL/3PFwNwenpp01iYD/cNWc2mw3T5AwhKee
         ivFFnD1vKJVzGX5b3mHIO7fF4XwsONyJZ+W+u6RnQhzRaE+YTVdtVz6WaWgCJZL6mtlB
         rtArBSyCJ1BgYsdywhgVn4j7fs3E2N42GRYVZ8mKheLh7MmnuIoPpL2XesVUemmhRFcu
         yU04hfryo77m0+nMA5AcUQVr2XZ+ikb/19Mjvrj/600rq2koRq1r4J9DC+q4/hl1ToKM
         SuVBGA8+SqWnyP+q+rt5+zGQTY4f45lHArZNxNmhnK+LQitUlwLONEWV6d/lYODTGFky
         MEQg==
X-Forwarded-Encrypted: i=1; AL+hErHcy+mCYp/bOuwILqUUeMHy7olxeQIQWnuoQepyVc8YVKZCscurU633A/kydb7ZWJXZ26ApDCE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGc0P2iUaRgXgfgt2uJ4f9nzqYPxFSbQBadex2FlaljxtREg0eM
	KfqUfjSTT9t5WQ2bTGuhOPx0aMYsTXdnQtNBIc5WLW78iYqJ4xAjTkJ/1cAwrF+BAQ==
X-Gm-Gg: AZFdTZdQ+t1ziqPszNYnTNqb8Xwxk4QtBzVCYApd6k95LCZ0kmw/O9SqI3wLWMSekfd
	iM9KChRU46i8W7CouAt6W4d7h+Q8TluXlwI731XBjwMAHfN3KlVtn+cpQVguTFx8aootPHVbQ0z
	zFVWVhhkEkZjSUJspCDaJwfYua3uEfYxvpdVtydkKj9/q8kfHeMb24Sd0Y2R00trJoFKsBJlsg5
	1mBRkdVqwpkAllNMu8vIGGV5bQpLdj2C8Rq6L7UPWBv0B6sVf3ZyRSkHKo0kdW+6D+NXoNFq2uH
	dW/NFOH6gwBP4iU5dyWxvKLnyagYf3Bdbc7vaHpUa+cITkyIvJ7/91IeyCqoIyzodJCAwlRxbJK
	Rnp0HoIKRnPoXZMMwNCjumGghPrbdV6oYCjFkGuFbnGCP3N6KSzdZQWFZAbfhDyUmj7OcE8Ezr1
	FnBESnKpeQFQF1EQwS99OHS2on6tAxIrvsSJXV0nWsCGw1/W4fMPN8k1Yy8Js4v4tA1dKzc6vuA
	QhnqC2tJCTbpJDo4Pi9WeogXPfNCeC/3OSOIjAxPkmbbk8WpUZbES/BJzBe3avtScrScGtN3VjN
	SVl96xcAP//d6jng+6S1mS+brLJRlyB+3YJRVp7k7pf2+NUBX3KHq4tNNym4awkPPuc06rfSWc4
	LO7LTBz22rWkRl2HL62ahLjzsoS9NmhuhkiAtXpOGiE2kVXoqwzoJcTBZ0xzCrgUn9c87wXMPpO
	RxlWYL07jNWumnBPeHqv4mCqzs5Ab0FikMV+uZ+c4ZOU3N7vKRseSvumVyekr1HDZSwG++qs2mm
	uFGhafY8ElXz46cQ7dN0CfBmX7ghahmDQ0VOpYRs6zjJJi1uOEuwYpQ/k6E+io/xP6m5s41ekQ4
	FinpyxsP28C7vkpzzAlBu2C7LHUVGUMhgyFfTqWn+ZMtrBuWwGyGu8lKjCdfd7ZA
X-Received: by 2002:a05:6402:e8d:b0:6ba:92c3:ff04 with SMTP id 4fb4d7f45d1cf-6bcc192d7a9mr4076903a12.26.1796575474549;
        Sun, 06 Dec 2026 08:44:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:34 -0800 (PST)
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
Subject: [PATCH ath-next v4 13/14] wifi: ath11k: drop a raw MPDU that comes in several MSDUs
Date: Sun,  6 Dec 2026 17:44:11 +0100
Message-ID: <20261206164412.2654357-14-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_164438_958548_DD17F5AC 
X-CRM114-Status: GOOD (  13.29  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With raw decap (frame_mode=0, or crypto_mode=1 for software crypto),
ath11k_dp_rx_h_undecap_raw() expects the whole MPDU in one MSDU. For an
MSDU that is not both the first and the last of its MPDU it warns once
and returns, but ath11k_dp_rx_h_mpdu() goes on as if the MSDU had been
handled, and ath11k_dp_rx_process_msdu() hands it to mac80211 with its
FCS and crypto trailer still attached; an MSDU after the first has no
802.11 header at all.

Let ath11k_dp_rx_h_undecap() report the failure, and drop the frame in
its three callers: ath11k_dp_rx_h_mpdu() returns the error, which its
callers already drop on, and the two TKIP MIC failure paths free it.

The driver has no code path that makes the hardware split a raw MPDU
into several MSDUs; this keeps one that does from reaching mac80211
malformed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 +++++++++++++++----------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a593b52cf8643..4f2fd68ca4771 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2113,26 +2113,26 @@ static void ath11k_dp_rx_h_undecap_nwifi(struct ath11k *ar,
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
 
@@ -2170,6 +2170,8 @@ static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
 			(void *)msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void *ath11k_dp_rx_h_find_rfc1042(struct ath11k *ar,
@@ -2247,11 +2249,11 @@ static void ath11k_dp_rx_h_undecap_eth(struct ath11k *ar,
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
@@ -2266,9 +2268,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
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
 
@@ -2291,6 +2292,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* TODO: Handle undecap for these formats */
 		break;
 	}
+
+	return 0;
 }
 
 static struct ath11k_peer *
@@ -2362,6 +2365,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	struct ath11k_peer *peer;
 	struct rx_attention *rx_attention;
 	u32 err_bitmap;
+	int ret;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
@@ -2422,8 +2426,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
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
@@ -3438,8 +3444,11 @@ static int ath11k_dp_rx_h_verify_tkip_mic(struct ath11k *ar, struct ath11k_peer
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
@@ -4216,8 +4225,9 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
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


