Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44096606A6A5
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yNQpe2Id;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyl8/4fr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ju/BxStB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=yNQpe2IdiFguzK
	J3RbwFBCNGtAnanr9CumPXy1b0hBBPUh3HL59oorGa2sLZ2TyBQ8CGu//+zYFUO95xe/gJfxRoGht
	Eq0wnhYVL9KjbWJBF0iHR+gP4hS3YrRSbXMb5kZoRYKqCUjNQOvg9LuNgHAtptxWqos6/akt70nOZ
	+/B5663l7kRw0GnVgcBouVh8hvJX/UXrJ/k8jM4gfBAMM1kES+l//c1btuLLGY1FoFH2ihRIZtPJF
	Ss4v1JlZND4hF2h1c2z2070ZpXRznlqxdq/438yt9qlvVIwoLr1IrONgd1aLbWR6xTwatnE8MNky/
	koW9c8rl12DL57m3nlBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOC-0000000Cf9R-3UML;
	Wed, 23 Dec 2026 07:03:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOA-0000000Cf6o-3UG4
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:03:56 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KwO1584867
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=cyl8/4frnMUrWOVplS+I2aMTFj3
	6CCI1CSxE9DopxpQcihiA5Hhrki6fEg2SXLkNHpMKZNONeCSnNZW/xthxEM+NGmH
	ATHOyGGgQzgGXD6+z24r/3Dx8IF1bpEJe+5MGW1RkHaRQXicufMXD2KvrFunsBji
	plxrvm7mVmT2eTxkRrMeKWOr1oSzSnVtsxG6u7WbzWDZVJDCEHgAUEn5yHl2kV75
	BJjmntfeeIdbG6kVqd28S2pFLyX6XRceCkiwnxe+ZI1eaUFWCgAtaqPBkh7a8PP8
	RIb4KwDpFs2RnbRyd+de3s+ygQerEGA01Uttj0UiLmXr5hXg1wCzjdVsT9g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacagas-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so16988115ad.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009434; x=1798614234; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=ju/BxStBcDTsaTLuQCRCzCrDUT/McXzQNYN+es6Lfmq72g9hxM3TCdqGl4HQQtBEM2
         ptgvGUchdsb0hGK4xsP2stQQ7dncYpoNBYt3/pRecct4P3oJtAe6xmvl+0922Evh/MSf
         dY12FT5DEoNN6gPy7SumrgTwK7xmAFQmBrH/NxVSbWsK/BGVjps15AeywHmNA6/hLxuZ
         5wJz0pyWgbjlCUybyE7z+CIjmzJ2+bD+KRUyuq+vEJ7AEc8KRao7r8/ci445Ayq/eYOe
         fQJY9FQiqmGGIwURwkk81tik1slxD4QrOiz+pz+4Dtl0zrsUmR0ILvBqe1UN2BWKuFBq
         PWxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009434; x=1798614234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=gtbRwsB5JSQyXTM/LX4XiH1G7pnxkSHMa3gy6QkvOZjyAYHN42AX9Up9ATcBuV4ouF
         LT1zaXtvg9LqlxDZOew8EVO2gWqGcvE7oSAt8CbCxqBv/GT0ZFgGJiXivT/vA4GiweOk
         kRDLqm5hEWwp/xXZ9SF0k/noqLEE5aSGBo/B4Mogodb4voIgYFQP9BSBItkJ6hR4VSKv
         onQhqfrFIdOk1Qih1XGjfHwvCQ6zavAWtHui6tCKaRLHXZ2gdha8/oNyYtInwalDF+j0
         bGJWDnDQbbJYZPOsErUZ4gzuSrgaZ75B7Zdi4r6r70WBouDJGEeoothnPrsK9WUJ8+j8
         41tw==
X-Forwarded-Encrypted: i=1; AL+hErEzJIV+MpQf4k0iG30aPTNZ/fYlrrDs4mkDw6X80s9sIWR8pAaofN4c/+czJdY2ujCUghYPP0A=@lists.infradead.org
X-Gm-Message-State: AB4q+uEchh3xF3Z6YwJCC3H++adFWsXO4JHAmNFlhd9M3DgNWeQdven+
	jgY46CVrlCXA/dlf6xYQ3FYCL15Lz+MJQyzr2GhI2AMDZEd9Ptnh8OlexTQOwafEhlQvajBYl1T
	Eib4evq8DeCbU/Nwdo1LRcu6SmRdImRAR75F5F1qMOynbpebQzjC6VnQrR2w3WDHZ0FU28+Kk
X-Gm-Gg: AZFdTZfxGIibt/Kqe31pVVNXYKovM1Z2mOqgAHLxQ7ru1rq4XhUvc5cj5dCUHytyqtE
	bg2WUb7Lg8Gid+Cpb/UfatMlGyz2NkIOe9PQcEOoOiuUryCxipey8R4mB+Wez2HLZQXY0vzycVV
	q+Dssm8diyhifIOrgaLGu9zNthgTXfmPGxXGM9li13De3dEgfHcNr00HNunPSVmhLxKnK2wa8r6
	s0YV0vFesvM2QAUxGl88Ciqfg/YDzf1POts5Mgk9Kc4FisFIXLhlggZ4iHcfJGO6oeROyTNHygG
	BQJHK3cGOhTzEUO6pkAZjPMWtGgDx7s6nkPyREn2DrKnpnU7MXxsFs1syqAWVtvplI0ZsfC06Gv
	vwU1GRuYcy6gMiAEp2Fvj0WUyQF0AqMRYYb3kr/QBnuVdS6yARVlD9XaNjWJnq5woXxgRM2mKuL
	Pv7S650orH4iCqvYHl/3d2A0bNAuGLptGc9HuyVFvH3BkiAWU=
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44569255ad.53.1798009433392;
        Tue, 22 Dec 2026 23:03:53 -0800 (PST)
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44568945ad.53.1798009432837;
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 23 Dec 2026 15:03:36 +0800
Message-Id: <20261223070339.2177493-5-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: p4pkwSh6KPoEj4QJRLlG2m8u7H6ZyXz2
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b725a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXz4YQOI4qUEow
 mHhE9DISX4nuH38uWB5HppEDxKZN3X4r7MX4SMzdNBdga4Zbo+Y/uVaL2I1b2ZW/z5sEQU9LdBA
 B1CFSVYMLyYYkUlrzNgQaFaKO2gNBDCHWI7bLOxJI/rMiPzHlWimmGTTOZ6ILOSyuDgnaIioN5A
 GXSBMI4aXhiCLW/O3pZXBb7tqLaDVvifW7TdvjughZcF7bBFWf1yIpc+Mh4nOifx0KDzcl7T5G4
 2nG8j5UFygaC+Mw6Gr/CkPr15syNchRAbDuGPz/+poL0z8eAMomJdZSFEPwEUMQhCEeJKz/fRvq
 aRZkaOybRjm8jTFgXpRjIp9XYGbND7tAauvna/JoqyNZIPp0ju7OCTEyYMUrXe2HIscuhZo1OEY
 WqrnzKzwoUCxVu/hv2ZnhDWsjcjzmEQOMxDCaevf519biZvapsvIEQjsPHxuRaF/IZB785PUob2
 mrlWWkTY1A66YiOqx7w==
X-Proofpoint-ORIG-GUID: p4pkwSh6KPoEj4QJRLlG2m8u7H6ZyXz2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXxRfztK9Qk3hp
 RDcYACprPrWklDXKyfE1/YmGhFxs7QSKACWH2ilLfqQEvL+riXInMsRIaJvZOpGarobVrFLkNrt
 gA/aUhkOryZgGj9D/UT4Lgpi40jkweo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230354_882083_97FFBF0B 
X-CRM114-Status: GOOD (  21.10  )
X-Spam-Score: -2.8 (--)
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

When a DFS AP runs CAC, ath11k suppresses RX traffic across the entire
radio. This blocks a concurrent non-DFS AP on another channel. Stopping
an unrelated interface can also clear CAC suppression before the check
completes. Radar notifications are likewise sent to all channel
contexts, disrupting APs on unaffected channels.

Associate CAC state with the AP performing it and retain its operating
channel. Starting or stopping another interface must not alter that
state. Keep CAC ownership tied to the AP's start and stop lifetime,
including failed stop attempts. This provides the channel information
needed to suppress RX traffic on the CAC channel without blocking the
concurrent AP.

Deliver radar notifications to the interfaces using the radar-enabled
channel context. Keep the global notification as a fallback when no such
context exists.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h |  4 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 50 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 +++++++++++++--
 3 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 145b8905cfa9..1c394de8b365 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,9 +395,11 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	bool cac_running;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
+	struct cfg80211_chan_def ap_chandef;
 	u32 aid;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
@@ -691,6 +693,8 @@ struct ath11k {
 	} mac;
 
 	unsigned long dev_flags;
+	u32 cac_freq;
+	u32 cac_center_freq1;
 	unsigned int filter_flags;
 	unsigned long monitor_flags;
 	u32 min_tx_power;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 1a237adaa37d..cdd0b4a1d931 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6758,6 +6758,33 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
+{
+	const struct cfg80211_chan_def *cac_chandef;
+	struct ath11k_vif *arvif;
+	u32 cac_center_freq1 = 0;
+	u32 cac_freq = 0;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->cac_running)
+			continue;
+
+		cac_chandef = &arvif->ap_chandef;
+		cac_freq = cac_chandef->chan->center_freq;
+		cac_center_freq1 = cac_chandef->center_freq1;
+		break;
+	}
+
+	WRITE_ONCE(ar->cac_freq, cac_freq);
+	WRITE_ONCE(ar->cac_center_freq1, cac_center_freq1);
+	if (cac_freq)
+		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	else
+		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+}
+
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
@@ -6773,7 +6800,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
 
-	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -7664,6 +7690,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	if (!restart)
 		ar->num_started_vdevs++;
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		arvif->ap_chandef = *chandef;
+	else
+		memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
+
 	ath11k_dbg(ab, ATH11K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
 
@@ -7673,9 +7704,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	 * during CAC.
 	 */
 	/* TODO Set the flag for other interface types as required */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_AP && ctx->radar_enabled &&
-	    cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef)) {
-		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	arvif->cac_running = arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+			     ctx->radar_enabled &&
+			     cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef);
+	ath11k_mac_recalc_cac_state(ar);
+	if (arvif->cac_running) {
 		dfs_cac_time = cfg80211_chandef_dfs_cac_time(ar->hw->wiphy,
 							     chandef);
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
@@ -7720,15 +7753,16 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 	ar->num_started_vdevs--;
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "vdev %pM stopped, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
+	memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+err:
+	if (arvif->cac_running) {
+		arvif->cac_running = false;
+		ath11k_mac_recalc_cac_state(ar);
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "CAC Stopped for vdev %d\n",
 			   arvif->vdev_id);
 	}
 
-	return 0;
-err:
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 38c91b92ad6b..3c423bbaa574 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8449,9 +8449,21 @@ ath11k_wmi_pdev_csa_switch_count_status_event(struct ath11k_base *ab,
 	kfree(tb);
 }
 
+static void
+ath11k_wmi_radar_chanctx_iter(struct ieee80211_hw *hw,
+			      struct ieee80211_chanctx_conf *conf,
+			      void *data)
+{
+	struct ieee80211_chanctx_conf **radar_conf = data;
+
+	if (conf->radar_enabled && !*radar_conf)
+		*radar_conf = conf;
+}
+
 static void
 ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff *skb)
 {
+	struct ieee80211_chanctx_conf *radar_conf = NULL;
 	const void **tb;
 	const struct wmi_pdev_radar_ev *ev;
 	struct ath11k *ar;
@@ -8491,10 +8503,20 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
-	if (ar->dfs_block_radar_events)
+	if (ar->dfs_block_radar_events) {
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
-	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		goto exit;
+	}
+
+	ieee80211_iter_chan_contexts_atomic(ar->hw,
+					    ath11k_wmi_radar_chanctx_iter,
+					    &radar_conf);
+	if (!radar_conf)
+		ath11k_warn(ab,
+			    "radar event freq %u has no radar-enabled chanctx, falling back to global radar notification\n",
+			    ev->chan_freq);
+
+	ieee80211_radar_detected(ar->hw, radar_conf);
 
 exit:
 	rcu_read_unlock();
-- 
2.25.1


