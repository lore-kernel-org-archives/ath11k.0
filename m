Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BE160A260D
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G2PawBlT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vpOwB5o8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=; b=G2PawBlTEzi8p9
	ufeFJPdI7ZSCxyFOhau9+cPHoApMasSzneBKp0fD4O5u8R4yrrvymNxZ8ihhdlP8BBEosa8xNMS3H
	OFM3nfhtabeb5dsS5cF5jXSbPYK4/Nm2aq2ZH8omlL4+V3W5S2x/Oxr5EDRzRHc2VESx0pr73T5bM
	f3NPKbzlFKf4pISR1ewknttcy7/eRJjDRFEWtQau7VUonqSVLyb6ts2pwluFPK3w3B42iy31g4Uv7
	50g611frp8am3nFK0+H3dG+c0XHddVoC9y8OiYtgZORtsIg18B24x7gsVzNFYdiVvQabdUdedCh6n
	cGNR/d08CVC5T3X2E02Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz3-0000000CbeK-25kr;
	Wed, 23 Dec 2026 06:37:57 +0000
Received: from mail-ej1-f42.google.com ([209.85.218.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz0-0000000Cba4-2Mo9
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:56 +0000
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so196167466b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007872; x=1798612672; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=vpOwB5o8FCXBsiaSwuu/S+gOrEljf64sXCWogLuOqm2xvqg2xyjQ3hq/GsEdIyvcot
         ndmeNn9wSiAQkyLKGouGomyUgAuXvfxQ6jhY5wIBW9gmqx6QppkU0v555xLe5vpESQIV
         WWJ+5yWRZ81C0HrFrXSCstJcma3jew9aWBF2r0eQOEpIOPbB2Sz/BjPQA0dC366luepj
         jA26uTJtxN6IcfT+cF4Gce4hU+lcxZ91wlDhbshw8RMBs2YdYzly+S/SmmnCc2c8NmD6
         d+EaUUjvnF7U3VmfEPupd36eZZtTT/maKpOVVLGBaH/JbfWc1XNtNu1INVrZ5PFWCetF
         EIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007872; x=1798612672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=KO/OKDgKs4IKx8Vv1TdmBf2KOdI8oLdyOUTgO7gYbGixOVeIIDelChqtk6FirjfzPa
         hKgcltdRz2gVE03ISXNQ0IVwMKq7orOUnTo8MAY1CmOQmc79uq6DbrIjfjR+Bucad7SA
         u3eWTQNKPT7Nd8ayLJMehhk0so0qRQvJ648UEA0ieT31U0EDLE8mXmD91b4gk9YnFee5
         P0iYRWD0IfY5ng1kjw1xXykGpbN8bTPwoW/9mkbHzJedO+Nno086/n+cmpWddtft0vJW
         wpCgGDZ5cnRdAe0O+uSSQ9QIMd+O2hU7yqX4upHTirGp/h988viviv9LZOuxCCxQGEft
         isew==
X-Forwarded-Encrypted: i=1; AL+hErHhagzE5J0qEvtpIDua5ajs3fK0UuLSoh5fpbeL2gRLNXhYyDD62mJtfwuXtFDwqrkavIKPl3g=@lists.infradead.org
X-Gm-Message-State: AB4q+uEkfV7dA8/TZvVnzx4B35sx0Bi9sx+dH5Bo87UeVr1/F2wVNsv9
	rx3tDyWEwu9JgE3gAX2vQjwA0WH/tY3uDGJHvFLkU9jPynzjiTOdmFnulpIdVoSgpw==
X-Gm-Gg: AZFdTZeCQzi2bsFWXaZVZ034Caeh9pnbL37pXoDis4ZQs2TLi0uGItX62N8+tBNtpjt
	8mWvu8tptWAtWr/lYvqt+OmfQnkZ6z0hNEzLCZLPt2li1yVGhu+VAizeqBh11yBEklFtSviWb6s
	A6xfkCIRiDHCxsPpQFBpfBEtwClU9PYawq/wQyiAQ1MT89mEnU+xSN6m5ze10wlSlVrbLiVtx/V
	wGsBQaUPkG7uVxtoe4CM4+CnHXhhGljz5gPO6U02y/6BTCitO5914/o32sh2WF3/5Uzx8GN6scX
	yvpfJcGD5EojM2TJN4DdNiH85G4+dKj9GNtsqFpE4GdXEqQ+sx31Xuwmutnoqiy5Uq1DUIQdM+U
	ijhYRM5cINo0mH6GiPkviAGxTFiiA72KwVs2ps4FEoRP1ASAmG7ArF+wCBGwDQV7VqlvdJz9nZe
	zlxtRyzOcF+p4L7OziTFSMaqX6b+RNsOJLn2xEVxLFU+rrZpUbr8ITCUNfI0FKqO3do7BCVSTH5
	dIv2RxfH490TDmhg+3rWy3yWK84xqzqXlCvUhloTYsQ2gAlcRcTxNBJlBUa5gOGj/0MlCLM1Bda
	4V5ybzPNJatrmN0fxrbjcR5ygPRxD2FkSbSoK/vFAntoJx45vqVx2HhliwM1u/Z56tvLZ5d/hXJ
	aLxvrzrvLUhpYIVotrWB5j6KND0QOCmpgycl5E86j+nBR1wx5OcHOFgwGrcPv9OlK8mNLNBdlX+
	tuDQst2GS1fetugjEp6R+Tlm22SgJi3blgMLTgrNVYb1OGRzx4pCQkRj2Jov7iN1GoOkLtdarbb
	WuZgSwHinn2yYon0v/KPVO2s03vWGwiVsTGofxgnKHsEh9uTOirSwCrr0thWsJeejcxBSVx0yAV
	vc+YEOxoWkQjVCf8e0g/sXh0jJR07rnLLA==
X-Received: by 2002:a17:907:9408:b0:c55:bfd9:921a with SMTP id a640c23a62f3a-c59ea801dbcmr318256066b.9.1798007872244;
        Tue, 22 Dec 2026 22:37:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 4/5] wifi: ath11k: give mac80211 802.11 frames of a station without decap offload
Date: Wed, 23 Dec 2026 07:37:38 +0100
Message-ID: <f16199175cf5d22ef3e8dee82d9475e5bd2e2e03.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223754_654436_E40B8BAB 
X-CRM114-Status: GOOD (  14.16  )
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

With frame_mode=2 ath11k hands the received data frames to mac80211 as
802.3 frames. mac80211 takes those only from a station that can use its
fast RX path, which excludes TKIP, and drops the others. A TKIP station
can connect, but none of its data frames arrive, and a frame with a wrong
MIC is not reported either.

mac80211 tells the driver with sta_set_decap_offload() which stations may
use the offload. Implement it, and give the frames of the others, and
those with a wrong MIC, their 802.11 header back.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 13 +++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 23ac48920c442..20ae0683a19a3 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -571,6 +571,7 @@ struct ath11k_sta {
 #endif
 
 	bool use_4addr_set;
+	bool decap_offload;
 	u16 tcl_metadata;
 
 	/* Protected with ar->data_lock */
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 429a3deda054c..2ed46c7c30cf8 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2390,6 +2390,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			ether_addr_copy(peer_addr, peer->addr);
 			check_sa = true;
 		}
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && peer->sta &&
+		    rxcb->is_first_msdu &&
+		    !READ_ONCE(ath11k_sta_to_arsta(peer->sta)->decap_offload))
+			rxcb->eth_native = true;
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
@@ -4238,6 +4242,8 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
+	/* mac80211 reports the error only for an 802.11 frame */
+	rxcb->eth_native = rxcb->is_first_msdu;
 	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
 				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
 		return true;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 558c2cf6646e3..7aad00d3ff179 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5323,6 +5323,14 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 	}
 }
 
+static void ath11k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+						struct ieee80211_vif *vif,
+						struct ieee80211_sta *sta,
+						bool enabled)
+{
+	WRITE_ONCE(ath11k_sta_to_arsta(sta)->decap_offload, enabled);
+}
+
 static void ath11k_mac_op_sta_rc_update(struct ieee80211_hw *hw,
 					struct ieee80211_vif *vif,
 					struct ieee80211_link_sta *link_sta,
@@ -9960,6 +9968,7 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	enum ieee80211_ap_reg_power power_type;
 	struct cur_regulatory_info *reg_info;
 	struct ath11k_peer *peer;
+	bool decap_offload;
 	int ret = 0;
 
 	/* cancel must be done outside the mutex to avoid deadlock */
@@ -9973,7 +9982,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* Not repeated when mac80211 adds the station after a recovery */
+		decap_offload = arsta->decap_offload;
 		memset(arsta, 0, sizeof(*arsta));
+		arsta->decap_offload = decap_offload;
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
@@ -10105,6 +10117,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
+	.sta_set_decap_offload		= ath11k_mac_op_sta_set_decap_offload,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
 	.conf_tx                        = ath11k_mac_op_conf_tx,
-- 
2.53.0


