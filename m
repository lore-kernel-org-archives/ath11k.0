Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE7A60A3811
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zcjNJK/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wBqFbVQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=; b=2zcjNJK/iynkup
	RCtNABWB1FkwdvxUJkQdtfuqE0hpvpeFk4AuqQ4TytgATwTDn1wekra13oLv1FysSGuE9/Pjjd2gf
	FUiHzGcsZq/rqzULI2hGOL1Q9xuc1XRiiOAgkgilT0Uh12IctgPY/OLz6rECJhAy+T1/bQjgXUmOm
	jeE+fhdvSnkXrGqTx13LLEKw+S9uy6M1lBadf/G39FJ/qenU5n9ySLWflSDWlIoW+1pD1OKykSdWC
	gUEO5k7pMq9VNYiMivMLOUV+wETM2L1UWhyo6k+Lg0I3XTUcWsfIjR0BTfQuQCkH2AGzTw1vNawEU
	ZENeVQu4o6bJoJbfZCVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZi-00000002JOk-2fcB;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZe-00000002JJ6-3Qcj
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:40 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso6147072a12.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463737; x=1799068537; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=wBqFbVQ+MpPhiqiP+7HDX+OK6yUnUR/7eXte3Lc49zouejw7Y04ON8nkGR2amapAa+
         CpOHu5UGraC6/n2UETpqDkAKCrvtZC0uixFxgsvSM9TLcBZCgq2aLEvLrqsdkrFmcxND
         Bl1xfHGQol5DFcDb+0GlW+h1AZBaKAk0mHl0trBF9XE/KSUBFZryIQgOk4rQoMFEiKOM
         MTCP0V3tvnkroNff2xHkEb3gOvs/4KaQ314GIhXXdLSHW0iNzf+RIlFfwF1sXayyDS2f
         8OrZXWL31Gt0LilxWEuMI9NX2AWNEEusXRJ0aS/QKNYLr4RUH55g1MxltrPgZXWzl2JV
         mBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463737; x=1799068537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=WZMy36xUnyV0JPaAZPFeIL7T6y0rxv5gxsWJLrIK1TGZ2g/i3cKJSwNT5z321yibhf
         Ff6LITgifyUglSpFHj0692CP3QEcrAZ5/ICkn8/qRrgByIbUFASfV43KeeaZE3yRx5zc
         MaV4uAzcFkAYnXoEOY4e+Ct3u7A8OiyDjihU8VTptbs14uClMiGGvK4awCuTfPEV8tXz
         Tqvk2he6gjeYABMrPqIlcaBIb/spxZRnKZofDRXawpIAH0ZZs7G8h2j4uVsAMRZ27/Wt
         Zd8oScKYmVzUXj3j2PfkLJbk5rLoylcyCq4KOC1hnC2QhROgjAw9c3Y/IjcT6BMWlm1V
         z10A==
X-Forwarded-Encrypted: i=1; AL+hErEje4Cae7YXBgdbKBSegHRldy5Dkvi2snvCqZTM2P7JujSN+7Qb0q2XNeDIyd3EZJLiYAJsGGE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ7Kfr1ovSx+JM9uZn4emxCaPpsXyUQ0Q94qHaskF5h9V9W5I3
	7wj1u/BpwuCrAwoOtfhvJd97d+o193Znl/KDsrp/FR27tfKM4R4BuzKwUEclOCORxQ==
X-Gm-Gg: AZFdTZdG22CveltsfMFd9a1qXSrn76d1HiqJbXK960W1yAABn0x6IK2pmkkk8zDW1WT
	fIRQQHOu3KKAcYj/INVprhSZIgUdPzr04yxHhxdiCCZeS3+WorsPhy3tGH6u49xesa4ct2CUTfj
	2ChpjWccGIqPjClYyw1xEGdXvzbE5YrmYemGBGuSlzM9mnZze8jNvaOPh+kRSk/049tWcPf3xg9
	1U7i+SezuQ05u0i+txy3YuLv75giyGQAjB9r6sUkjGRoGthwdEQWrL4JgKzBpjQ7HNVggC8WjHu
	Oxr3RQ+RC7ZNTob/YjU4xZiaXk9rZnDq1/Akvb8u24wgjUf79CYBAKxBAaqmaSwmIRc2Mt7V0qQ
	iRxo39CZHRObRnExT6f4IbkFfN7JtxgGufYaFrviAUEN+9IzItyOsptSSlFp+//lxNdCQGICMOW
	RJNiC6xKHNNPI3af2SNyD+CzT7syJV4xG46DMkqBo2fvFT1GYQzi6GQ3luLiuJneZnvLqoykEGd
	6lQiZNt1sIeMYjlk8EbXCQ9AMmJ11AEMmslPGpQf7kn5G9bCiYSAn6PDEC7QsG+1L2fr4cNcvaZ
	PHo0uhfk8GAPjj1SVowTv470fLZA3o2H7jvkM6YZfxOtUM5XC8rw3ACV+5vYrxboZwv7Cs7qeCf
	SJia2nm/T3R3bgRBvRwaPUQvycTZK6UEqSrt7wqTiwkUi6r+7XcaFxW0A0crDom3yXPT7u0XUXr
	HN6O9JO+oqFFj6Gc9JlKJrCBgCI1J+VWqKa93WAqGhck3z0HopfxVWpRNR1cMjRMNclSUxZI7jC
	66oyPmln/DrC36jLw+jI5byCJCJ1friVPBfsWPTb99Q8kGQ1C555e5qaR+0VPNMgFpXZOuVuY8B
	yHV6f/LPAsx9pZQYEkFqRGrhBxMylHjjc33gxjiSTZQxKwD0RPeSIoMvcr92SrRyuRLu4E3ubTs
	DfJkbpWyQ
X-Received: by 2002:a17:907:859c:b0:c56:9465:ea0d with SMTP id a640c23a62f3a-c59ea5fd6f6mr1101504466b.4.1798463736757;
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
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
Subject: [PATCH ath-next 03/12] wifi: ath11k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:23 +0100
Message-ID: <c24d5ac8418c977f32ea08de5c751b61ed827555.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051538_911687_096F6FF3 
X-CRM114-Status: GOOD (  15.54  )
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

User space can limit the TX power towards a station ("iw dev <dev> station
set <mac> txpwr limit <dBm>"). mac80211 passes the limit on once, when it
is set, and ath11k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: 64f1d7e94daa ("ath11k: add support for controlling tx power to a station")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 60 +++++++++++++++++----------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e2948463cd595..013647eb41cde 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3105,6 +3105,32 @@ static bool ath11k_mac_vif_recalc_sta_he_txbf(struct ath11k *ar,
 	return true;
 }
 
+static int ath11k_mac_set_sta_txpwr(struct ath11k *ar, struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = sta->deflink.txpwr.power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -3161,6 +3187,10 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (ap_sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, ap_sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &ap_sta->deflink.ht_cap,
 				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
@@ -4938,6 +4968,10 @@ static int ath11k_station_assoc(struct ath11k *ar,
 	if (reassoc)
 		return 0;
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, sta->addr,
 				     &sta->deflink.ht_cap,
 				     le16_to_cpu(sta->deflink.he_6ghz_capa.capa));
@@ -5279,32 +5313,12 @@ static int ath11k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret = 0;
-	s16 txpwr;
-
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr)
-			return -EINVAL;
-	}
-
-	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
-		return -EINVAL;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
+	ret = ath11k_mac_set_sta_txpwr(ar, arvif, sta);
 	mutex_unlock(&ar->conf_mutex);
+
 	return ret;
 }
 
-- 
2.53.0


