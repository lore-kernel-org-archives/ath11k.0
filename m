Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5AA60A3818
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LSnv+kjD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ze9IZOjI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=; b=LSnv+kjDTNkCse
	uNTVVMe85gYIPf+J0/ChxxYwJNUOCfaBE0/BVD8y9yoPvEjJPmKoYHJnfQAgfkbi+J8jv3JVuSXg8
	0YkG24ZmPjnexsmEfiNqRuzV4fcBGDXLlmim/wj8qM7mr5BG9AbNXDZa/u9bOYXwDdzM+Qt8ckZyw
	w2loF241gI4MRXWSBfZ1DaCU3pajWk2jccl3TOuJ7ntZ7O4TWBKVvhoBt7Iq/G570A7vGJCdSfzA/
	+3FXZ5a7T4blt3iX0M5G/7/pXIPMWUtjytN+WhnimW5T2sozG9WH98A4hOUrJT3LtGOtlPOCQV47g
	52HeoHbZVk4NPCVKfQWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZj-00000002JRc-3g21;
	Mon, 28 Dec 2026 13:15:43 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZg-00000002JKG-0ns7
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:41 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c559e9bf774so675951066b.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=ze9IZOjIMmFWkEQsS8SA1GuJsmFZcpK+GQ6j4ZnOjF2lMKQpLMvIp0G7KYHN26Wsxy
         zq8FowA6apwuV9pqdal0TGBT/jIJMGuEeD4gQVCYCJIBBO5iTuzWfp4ZKX/q6FSXxuMX
         ckLIO5gYZmAkjUUCnOnc/Ygmruelzh/twao61jYNWuY8T7XtZQrYyFM6drxk5nLm4daO
         YxkXbfiPMVKHnSy+dCAMSJAtOe9qRu1FavHELd7jg5Oghaq5lHc1LTTq7j6OxlaolFjg
         19vFSku5ePj+I/BceDP36nyYeZ1elvD8e8jXmbhaaa5xPMYTUBxogDwy93iA4XffPkZa
         FMrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=MCUW/29uBlxp/AtB3csKnVltH7oAqoeNXvoRpYbmSOAb1zisrUgZqlOz5oRdt84ezF
         y4Uj6/YFRrITkJFG6KOFiRzLkuZkOau8QX6wPgeaz+ISfkMXxQ1pCBMx6CmPx1NfII4R
         o5oY4IcAgbB9ZtHOGZ94MHxaQYs4w2Q5SkfXL11zEp10h4Lb5bWsd2U3Dhw5pgC/nyXf
         7JTABJS15NnnCzF8rloIuPo75HIdttECjfUJ/hd17KUDmeFigVrF3TYUEIQDdg6cWxXt
         WORUjUkyhnngrbUGMr+h+dhey0Nl5LZpMOuJQXB++EDSmSTkIzkHxUO+jX74aLrQPEFB
         tJRQ==
X-Forwarded-Encrypted: i=1; AL+hErF2upXcs5rkVj+5Vm9wC49WyRAXsDKrOgZvyF+23e67End442AdxGm1yDSjxI6i4igO8casfhQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHTgW6Mayq00EQk+x801Fv77Q0doODv4WsWSs6aoORoo+orfk+f
	PS/Ndql7XIx5zFL7qBNHbmKx6fGG5lXtAsQT6cKR5KKcun8tjRVopuJIH1NYniypJA==
X-Gm-Gg: AZFdTZdnpIFzb9MCO490gSo/R4ckscP5Bv4pQ8wXvLw2dosW8CvsWWu8obon6HJkGw2
	9QrzI6pB7Ojg022T8x6+HZiwG+cPbGnPE5EGuhqnmGQ+jRwGTqiB+r59tZTFMqGlOWsZ6RZa9vY
	PyuBochEjI2uYt2GDZ7v/vq6Dd2maO2ZVai2/D8rtP/Sa/qIh2J7gHY30ZDx5cNMlMDIuDvB5s/
	oX4POST8qf9uRYHzYGYPY1ezu5SgDaBFSB9xUrqDJGOh1KVPtacAJ2sUZk3WGVi8xsQWlNSTyBw
	Ht9mZZBcChc8Iphw5MeeUNn4A+SrAtLUo/OBeIWpkVT9FYaTGQglJPGwAtnu0Se9nxccHxWz+WF
	iwZtP1vyPdlipV1l4AawX583RC0V3rn8deZvJVjzPRHug3QZxn/Z9w9SLZ5eKmV2CxJRyXNMWNG
	uQqnl+0V5qKegXY6sFqGqwwf36GtMa5ez82yCDYW5VSnafH00NxdaRtn4voNU0Idrbl92cZzoeq
	oj5pRp39bBHot8popzy10WaeN478zOvxhwWVY/WJxf4LqiPSRuglPnO1R0bAXvIXjITFkr2DFXL
	r89R0NG6vLJOwgzSA4vGqlD7xEz/IqdQMxtzza2Lb39VD9gWYS4HVDLHCAdAt7GMy8jSEF4Sios
	bZiHzJ3J1cGUls2ZvgjiMyxakeuGV2o2YrQ+wXqLlWPbB/h5Zg0DCqqzoMoc75D3NFyf4/hf2uF
	86/SzjFjyI+MMkxXd/ywGzJypdotpCVHqkH7Jsj4IP9L7fLu8pJEFmm5N8NrDBpOJYkzVJKexjB
	L+06n6tvMdCRM2alPnWeS9GPQ4yHMIMozWl7gVlBxp6gzIq8P4HHB5khw6YZjRqusdAaRQcOhyj
	Jn75igOn2ZU9+G1w15f/L9G1o8ATqhU/CMzzHYKgYI8/58IQiNjD2zB4ojy66jg=
X-Received: by 2002:a17:907:180a:b0:c51:f6:216a with SMTP id a640c23a62f3a-c59ea81c3camr1134425466b.37.1798463737611;
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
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
Subject: [PATCH ath-next 04/12] wifi: ath12k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:24 +0100
Message-ID: <583ffac84287569a251475d4e737bb217ad7a3fb.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051540_313142_189A8C62 
X-CRM114-Status: GOOD (  15.14  )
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
is set, and ath12k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 67 +++++++++++++++------------
 1 file changed, 37 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 1186379ee09a8..e74f8437e36a7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4056,6 +4056,33 @@ static int ath12k_mac_peer_assoc(struct ath12k *ar,
 	return 0;
 }
 
+static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *arvif,
+				    struct ath12k_link_sta *arsta,
+				    const struct ieee80211_sta_txpwr *limit)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	if (limit->type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = limit->power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -4152,6 +4179,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -6806,6 +6837,10 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 		return ret;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, arsta->addr,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -8161,13 +8196,10 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 				struct ieee80211_sta *sta)
 {
 	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
-	struct ath12k *ar;
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
 	struct ath12k_link_vif *arvif;
 	struct ath12k_link_sta *arsta;
 	u8 link_id;
-	int ret;
-	s16 txpwr;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -8177,33 +8209,8 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 	arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
 	arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
 
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr) {
-			ret = -EINVAL;
-			goto out;
-		}
-	}
-
-	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL) {
-		ret = -EINVAL;
-		goto out;
-	}
-
-	ar = arvif->ar;
-
-	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
-	return ret;
+	return ath12k_mac_set_sta_txpwr(arvif->ar, arvif, arsta,
+					&sta->deflink.txpwr);
 }
 EXPORT_SYMBOL(ath12k_mac_op_sta_set_txpwr);
 
-- 
2.53.0


