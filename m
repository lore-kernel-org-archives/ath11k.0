Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A1560A6F77
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLIPATg/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c/M1T7zQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=; b=HLIPATg/h+orAw
	8h1Sq6u3mFXz5QvLJI3bkB43OFpPWdhGJTUrJ/1lP8E3QXu/MfH4pn/b09YggPnhsQ9Nr9uNzJLRB
	PrZrIRgjc7ZvJlaXfD4r0gm41MLokS4o4Frzno84+w0En2+FDksVhN8dChe8I2XpP2X0vEIsOK09b
	itnZYFni4wyCJdvsnOkXxfDgPYixs2war2QVbRH7+ndWp8ejDX9xXueBSI5uImVGuS1gi79e996Kr
	hJiDCiAXqPlLKdKboZj2/xGdaA9GJ9r0MUAqNmPgmoXL4FJ2MCenQ3fg58aU7ppEh7XBF4kn/JFEb
	hi69B0hlzIsuXIdSkuuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZr-00000002Jjk-0sn3;
	Mon, 28 Dec 2026 13:15:51 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZl-00000002JUc-3kEH
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:47 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c526cd606f0so680055566b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463744; x=1799068544; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=c/M1T7zQ4RfO4BsHxP6oW2FIqxZauU2r6RFn+PDlK8WEPBt822WrvIWTEdbXmP/77d
         x5a20mR5n+Ysl9/KlVghPbvWrOxL0pTZ+vlM9jujcn2OTdkVmzkZvkcz5ahJAXHsBbwn
         ZkDK3WLGnIM4ULdB8E9h7U2V6pZKRk7TCeByL+fhem+facHjWBHTbHtUun5H7mhMM/a4
         4cgw260aoHZNxCDeRjX/NIhxgrrvzlEH73GviyTd2dwekGsHgxYST3TXhDLnUskn1tNL
         6ntkBBZKe1wE9/om66FbSBPWpRCaieXba/bS3bKpZ3E/V4xj/mHdnULkLJepGUfyrVav
         5iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463744; x=1799068544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=RJGM83LjWbhMlIEJXnNgTdPfpsgeSwrKwR7ngB2yr8/LT/pjthII0ikeaMvC+kBMur
         UxwKXF0/17mr1WhhfbVeT7Z53OIBb8W0cnPUpGJQOctpzly43x7YqPYXURqT0vg8e/Vo
         LX9uTpk4FWhcztcYKz4TVq1ytId3IF8x0doG+BKhes27/XKow3Anc7fx5fbRiOzoYjbZ
         v9yJ3X8UgUdfeWk//bF9CWjWDzXx4hYImkEKS2icsmDPcXOxLoJFERETblwvoo7dDdf8
         /C1FiU2qN8ssKg5vz8t8hfrqp2P+R323GHXvN+zl2t0AvGXX3hfhGZgTNW30Eu9qOaSm
         zQqQ==
X-Forwarded-Encrypted: i=1; AL+hErEN5/3xpDhY/ZiteSIkY0FdH+ifsvhS0AVL6rb1lEpSDDFPUeTg0hIzXxaMNvhYCTn5NYPWDw8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqnV2ZE93LDkneRJdZ8nm9FbNVBFqYGdyevIL0yOLUb66oGWfv
	aZOWNoqr/iNpO16fW+aFhrWPLwvSMyOdIAr6H/ZgD4S2zAqzaE7Z/SxFtaDknMuTAA==
X-Gm-Gg: AZFdTZeCm5WL8dexsjOFqAYxjEQCBLJcoYi4ucJQ8ZeipUKfEg34g2dDeIaFbJuDG7W
	uvNhKt3yoxFJ6sktmRL+SycUHFFlPcA/ilmTXNvtSvdVHTYmxm17xEWyGJn7buqJ4WV+HSNKBrX
	yrquR67Fupj1akFlyRCN2o784Ed9oOPUUkdQBLJnD4sMhzyfT6+iNnGkfe7VvuYay/Oesk3ohcI
	204LtBd3cQ3XaqJF22dbepiCVH4xvx8IsebmUEl0z23x1hCdv8NV926qWFWPwik0GwJxFg7Xh9r
	MWddMpZEpgpAj5eu0RKVnFC+C0xpa3WDzbsT84SB4pdFQBQqk7u/YMJSsLTigJVDkYeamg1Vuga
	ERy3gygQDpY1/EGHzzW5RUfkgkoUakNBeAAuNeoX1hYW8Eu3T4lQ2Ocy1ioayxA+YyGg4pa6HHE
	UhSd903RcnHplOYbxq/dJmKHaPGMutL6jqU+J43+1FjaGCm79x6dzsFWMKNZDygbjbjRERsYmcp
	viX7AlVgBsqkyzH0yfGBdyymRxUXJu8xM88blSJ/zzT1Feu6/DHFRmwlNBUaWxZnpEDg5bbYI4G
	1zPrpf4moVYXkjXr2l8bow89DgHDAVQrJLtUF1wfv1KEYSSh++uepDZykvaD/plmEKxdWveuB5D
	Oo0GR31PvovnVvTfBb0Kj1XEiSzZLrBMFOjQAl/hN2fP7JiXvMLpsbnpY6rztMAWJ2tKJdfZpnR
	3dmX+aOzjkkkbX3ZvAxpFLtsxp6MhZGoy3fJgq0hskfsq03zyZVhS/HGLU9yEslWx3GI9YNHg5t
	e3suMqqObZifX/pIVwWWilJWEdczpg3jshwSydvOisRyuD3lhRjM/43ce2BABSq3gNjsdauKKOM
	jxHopwQOiq0bnaDk+BfiIX8UCukFUrhc+K2IJkbs+VpTd02KqArXrClqWoAheuE=
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id a640c23a62f3a-c59ea82f14dmr1169077766b.40.1798463744232;
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 11/12] wifi: ath11k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:31 +0100
Message-ID: <ae619c66881417a88943297809be9af78b8534fe.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051545_981545_A8D78380 
X-CRM114-Status: GOOD (  11.66  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware switches TWT per radio, but the driver sets it from the
interface that changed last. mac80211 raises BSS_CHANGED_TWT for every
AP that starts. An AP without 11ax that starts beside an 11ax AP, or a
station interface that joins an AP without TWT, therefore turns TWT off
for the whole radio. The 11ax AP still announces that it is a TWT
responder, but its stations can no longer use TWT.

Leave TWT on as long as one interface of the radio uses it.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 35 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index be9a59071c6bc..e9a738d568ad5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3580,6 +3580,28 @@ static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
 	return changed;
 }
 
+static void ath11k_mac_update_twt(struct ath11k *ar)
+{
+	struct wmi_twt_enable_params twt_params = {};
+	struct ieee80211_bss_conf *info;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = &arvif->vif->bss_conf;
+
+		if (info->twt_requester || info->twt_responder) {
+			ath11k_wmi_fill_default_twt_params(&twt_params);
+			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
+						       &twt_params);
+			return;
+		}
+	}
+
+	ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3844,17 +3866,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 	    !ath11k_mac_vif_chan(arvif->vif, &def))
 		ath11k_recalculate_mgmt_rate(ar, vif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		struct wmi_twt_enable_params twt_params = {};
-
-		if (info->twt_requester || info->twt_responder) {
-			ath11k_wmi_fill_default_twt_params(&twt_params);
-			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
-						       &twt_params);
-		} else {
-			ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-		}
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath11k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD)
 		ath11k_mac_config_obss_pd(ar, &info->he_obss_pd);
-- 
2.53.0


