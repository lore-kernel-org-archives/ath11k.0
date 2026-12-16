Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A7A606A69F
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6i6dyZr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARVvFVem;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5qriVg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=K6i6dyZrjqCrw6
	SZRHlLiqQzQHnD/YMxt6Nv/JacVBIKkzjFQOILKbCM8wukv5RTFSiU509mF6Vv2NiSXmZwgeVAN1p
	9xg0R7kI7F9nCOLSPwdJgD8fBTcQclitV/RkZgL9Ch1g2XaKHkIoggqKY14UTuopsO9nxU8v65amY
	Nj09MW7O2rxP+HSwiQtECMjoJcKpvsntTdXMHmf5Vrv9cZOTzldCx/0PEmX99vtuybgZwpuuTQh2Y
	mnfyxN2HBC71zsxNgagSvV3e0btap5l29IPrkaE8uqHV7mD0NgeI4IoRpYRcQRfLEIJcr7KSHnDgv
	FmC4e9Q7ovBD6pnt/d1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY8-0000000CU04-3bKp;
	Wed, 16 Dec 2026 05:27:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY6-0000000CTxc-3FVT
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:36 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKBJ088293
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=ARVvFVemh6AwRGBrA4xefP8YMcQ
	8aQUXvEHMwJcWLLT13mraSmYrryi2Zz/a5WAejK6LCokUKfWwKg4mPBkI/ZI3Bkm
	98pqLdCEOjVVVMCKPDpt6Bja+j8AKxIvU0n7pGYunMaJXqyuI1KMyUMJWLHmjowh
	XIRo7sygoCKB/H1e00mi5PkTL8fzmmYt2c+pHqBBKOQonA1TXKkj8dozJzVbxVG6
	ercRYpxpQr2vu6jxSDmiIRPORxh/8Ng9WFx2VZHzY60klbfpoywMkZESBKr2xKa5
	7gwv97VwINNJ8CfqpQka3qC5uYIHX6rlcpWrbSLCTUPj0tCjNXaOuDpxAYA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvhxfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:33 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso1365248a12.3
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398853; x=1798003653; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=O5qriVg/RCGMciQWcb0Gnrnag0qPuxd/rDrTsp50unVuMWpJPlDyv1Dzh7L9DHrOLi
         i3FRNTGdVvyr2391SROqdPjRIletktZXgKqE8gezHgTNxr7TMQdDhUHug3vrc16SJNXB
         bLv62OuK7GVg5E+dY3wuPYBjowIx9+nCoBhVHzIgnpG6I/xBjiKq2dpZHosDv6ByQrUl
         qjZc/ubrGcI2Og0JXnMQokhq7US2XSE3k4oNNoGRsDVZsAYplJr1JtygJKLKu4tMyWPp
         N5/FIG0FBfiZLz13LwJ3378+wdiwKXSEJtBOU4RsuGVI5BbTshNiCIgFvPBOdNF3gm6V
         WfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398853; x=1798003653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=KEL85HF81c877mZIm9Mj5G6FUTpGOyPV90eRbPnq+tLWaCw352XEooRIEFlEUPRZbo
         lcR06mAKStLcXm9BYSqIjwS/DkE41CJ1uLM3gNWB1ZBDXzDID3QodgEr6Z8j4otn4QF+
         U6fSj5HbUoQrja9p1ZbeVRoGhg7DmZbn3z7HDDaBAwlFqeaMwf+H+aoCgYGJ9q0hUGg5
         uLRFgus1mb8sfaDua1OumVZxjsEZ6e0ox3QJCx2qLUpasBhM1dJfZGyn2Yb27XpcWy6e
         M7pizLbWz3dqTCGy46/ChQI3TRZMDKNo2Eezw6HML16lTSaB9R6DHcV+XUz87YmTX6zQ
         HMDw==
X-Forwarded-Encrypted: i=1; AL+hErFZ8mq2Z631yUODovanOSHdoJ+UjgXcJxzw80tSoqHSRPvIbj8TIOitYrzINBA5jxcOldO2N3M=@lists.infradead.org
X-Gm-Message-State: AB4q+uF8Tk6PvtWOXaOGV0UKzsIzTpAByKbotGLMSPBtBvpEDDjYznHs
	MRasH5UjDCSKpq59hvaTjmQTI4WPwnCoGPyE3TjDR5vvEjI18m8ho9jPbEHAXP98QwAXGnAEaxC
	ElSMHzgIC0he070un/Gw2ZCXMpRX6vvJ6pq6pnLw2vb/V16RWi8sqFGd0dQH7KryI
X-Gm-Gg: AZFdTZeQq/x3AWS+hQog23i4M9/50y8S8Pgzc3ScYJPdqoRapFtyF4Knpg0Fa3hyVG+
	VfSt7jONqrKA+OMOLprnLzadsaZKqp318BvID1IfybdzR+DR3hTQQ7DHlSgxuAoNbfdCCXM7qAf
	FdU+defAokY2zQWPP06qHMckvQ3A1ZsUzs+TTvC5qTB5g0dBQ0993RRTyPnUQBKZ3vjdzesXvZL
	SjVWQmy4l7RDF4Ipd6MChMsr5Y3GI3LxOt67UHQ1PzpHTsfjMhZjtg+pGXl3TXgkN3lTKZx9mDe
	vOlw5XD0ZsRhwXuLBv8ofRFJVWhKE/XCaeVyBPDfR/99TtB3eRQRiCWPYMwEJYZBtJ5DOjLRG9O
	i3ccgj+REQduYQYcScGd8Iyb+AaqJQIMhuoOXFkyeODJ92f/0XzyyEvNucC4faeiCcVs/u+VqZU
	DAFQOzFHQh9DJiSNyUuPZgY0U0AlMtJY3vXriUJMVC8iOoYoU=
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603723637.26.1797398852661;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603710637.26.1797398852009;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:31 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 16 Dec 2026 13:27:15 +0800
Message-Id: <20261216052718.796129-5-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX0e1NKZVv/cOY
 hNLkHsCRYnVpITo7hEoyyyYX7+6Kqkdylx4EB1fZ2NMTa8Qj2jYeCMPLinNESN7ZJtQj+TPx11R
 D86vEa13dcZF2RAae2+HG9jgsDab04U=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b222145 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: PWdu_LWR2oD707FE2kQk2OMBp4YD96i9
X-Proofpoint-GUID: PWdu_LWR2oD707FE2kQk2OMBp4YD96i9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX0g9JxAeV4ooT
 /c6JMBxWvEkjKmkk3BzAb7PSC2ZH+aiQIBQ+rskPsVzSMcfo4ZTuJsYWPJliw3GuAGXXATzvow+
 e9CgRv3uY1AIL4i/tr8mS1l5WK9P56wLKgu3tWUJQgIGVmx3ILpQzsNwcki/eo4R9xJouSmlwiw
 TcICNcaxJsWHpA4dyQNZtII9xYycdUFc0Ys2RQas8TopJyQVyArWPwzF1f+ut4vN94e8IavEPH3
 UbcCQRFCPSM8L7WvJr9Gs7xPsWroFB2GtL+INHXsf1HcbLRbPgn2NajmxdZmYfodBtBmzsUhAcu
 G7U7re4MBcavFwuAzbFNjlUuOuvYcCvyrUwJRTILzolqgzHm0lB+yismkk/sc8BmckySn4XhQv2
 ynGSbIa85A5o/TfGC7fkFtWdlSvHsZcDMU/bKoagY3fQuusD1wqq4pxX8ki6qg8mG5cQi8aCrdg
 7yEtUzoh/ZU1jAWp/aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212734_937385_1094524F 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


