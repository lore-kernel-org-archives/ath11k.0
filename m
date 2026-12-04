Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C10606A32D
	for <ath11k@archiver.kernel.org>; Fri,  4 Dec 2026 00:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zh9TTrqW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsvB+qLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ia0EerHHsdFvaiFcFx77psRIuKevvoQ8iiq1jTr3t04=; b=zh9TTrqW6FYIhPEeYL8LP5+R+I
	Zii+bx4Sudm0WieOmStHEOcLN/YTmv4HhiPha0UalJa7Q2TnFKyYr3uEmdRzmkAbzUfLqkgnuKGAu
	G7nwE+QFHFC89neQIRfmuvGYd/M9abBox3Urch4wu4nixcWA5NqT71+m4xDaEHdJQG7arq+zqv0VP
	dcE84fUoXRTw3F44Ty/B1UipthIEvd02FmLOGOZj8wsvjXSr8tomoYKMwbmW4trEpesoMHP18Bz1W
	hxpyG/SNRpwRlT4YK2oFqRC98nTQFrsBaR0pjnAkqIw+LhOOX8+vcL8kl0212loxFE84NhQJ4PVdi
	fOAYEKwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHBF-0000000GGQd-0ENq;
	Fri, 04 Dec 2026 00:29:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHBD-0000000GGQO-3jDX
	for ath11k@lists.infradead.org;
	Fri, 04 Dec 2026 00:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CE1D6131B;
	Fri,  4 Dec 2026 00:29:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796344178;
	b=TSx4f9HYY3Zr0IDfiNx+XPXxk6s0+fIVeh4dHXwLj4NKs6+sIi1ldD+dqTM0zPR+ipFP
	 foGTRBr0Se2bkZRKfZIb86FjVW/TN6EgMOKvcziFSRpAREWjTL2O02g0UulCsTiFYzPvK
	 1codTXM6MpxMVocumnZ4H2JOwerQwMwZhdhBouhoZdyQ7K8jCpPFr62/A9D9eae/ns31S
	 5psMknN9mrIsoxOHQbeNr4WMtIs4RAyipyi6Dxn2uyiON7iN033PBAS/8MBp62RjtVRPr
	 z4/1H46178EVPnCAHtI7C0lbFVHJDsRUGqjRYtlojCn8RM5LB55A1ThqZcAXBHrZiDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ia0EerHHsdFvaiFcFx77psRIuKevvoQ8iiq1jTr3t04=;
	b=hiYjQMouL/K3+Yv8WHpl6jODdzMyzB1TvLsbeYhrNIPuuf6+G1pWxIcPCQwPofvIl9v7
	 hfYiTAdhQZ4G1oD57kfIZYf+x5E8LvCEekFJqD+A954603p2ztL746StE430popGghdHZ
	 335Oo4nvov65ItqQ2DqAB+owVw+1vmJ4UV2RYFGwq2W7q9cT0ZYhgqE7D04vhf8wt+JRi
	 +GrChHlZOtgknRYRpxAWE6eYLFDIbt9VGOc4t3C1pS9IBSbtOLO9/nuEZHZg9u2O9VM/u
	 tHVmeLVC1TX4EwFxI07hFe5THM46EnBlWzAs5A7T+7NTjSVyH67W/+WEwwH1w5vC68A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16F8F1F000C2;
	Fri,  4 Dec 2026 00:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344178;
	bh=ia0EerHHsdFvaiFcFx77psRIuKevvoQ8iiq1jTr3t04=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lsvB+qLc/tYNmeATAp1w02NrJmbRmMHCReNxSBv1GrWa7oF2FRwbfUCoiSLIa1K3D
	 Mw7T2Go7KXEolHpDQ+UZUt6X8XO25HCPujrtWcx+rZLcPki2Bi/D9dnQoeB0d4FNcx
	 TKP+TKOsXPVH6Q2GsV7e4poUCdL0GlvFTZr/k6KyHci3KHCMhpaM+CMVeiXbIZnQ81
	 P+0kMtNuZa2rwe7rYFEWUdewuRMLDppfu/eJCkXsrQ1kAkPSkVziBcrNo36ApxYS23
	 K5vPmC3hGVV9WzqYze75HAIZHDAvibZUoNk/Vz3XP7tL81Q/dAB6CEReoFcmg1Ka3c
	 OXIawWcYL8OLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B8694135D;
	Fri,  4 Dec 2026 00:29:37 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 18:29:37 -0600
Subject: [PATCH ath-next] wifi: ath11k: don't enable uplink OFDMA or
 MU-MIMO on IPQ6018 APs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-ath11k-ipq6018-ap-ul-mu-v1-1-5099c997afd5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHAJEmsC/yWMSQ7CMAwAv1L5jCU7QJXyFcQhtIaaJaRZUKWqf
 yfAcTSaWSBJVElwaBaI8takL1+BNw30o/NXQR0qgyHTsqEtujwy31HD1BJbdAHLA58FqTN7Z5m
 6nR2g1iHKReff+Qg1Qi9zhtPfpHK+SZ+/Y1jXDyJv89mFAAAA
X-Change-ID: 20261203-ath11k-ipq6018-ap-ul-mu-0925a810948d
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344176; l=5587;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=iAmVTuejh0Cf0Kd9Y1h9wGurr4uk+0mXQdThVpghF8c=;
 b=XLJazDgyRK2MhuWbQGSU6+J7IKrHhUAJAozYg3qA9ALAlPxPPyyNkc591X4D4tGzGN0g2ja0H
 9GIl+NNh6H+CI8Up6pCIUaSg6jCothJuK4cyLMk8oUA4u2yKf1iGy/d
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

IPQ6018 firmware WLAN.HK.2.7.0.1-02409, the build in linux-firmware,
can stop transmitting for 0.6 to 0.9 s, beacons included, after a
Basic trigger frame that asks a station for an uplink the station
doesn't send. On an Arista C-200 AP (IPQ6018) on 5 GHz with an Intel
BE200 client, air captures showed every gap of 250 ms or more in the
AP's transmissions beginning right after such a trigger to the BE200:
Basic triggers for 2 spatial streams at HE-MCS 6 that got no answer
(the same AP's triggers for one stream were answered and never
followed by a gap). During a gap the AP answered none of the client's
RTS, BlockAck requests or data frames. Every station of the radio
loses the time, and a client that keeps hitting it falls from about
300 to 30-250 Mbit/s. With the radio in VHT mode there were no
triggers and no gaps.

The driver enables uplink OFDMA, and uplink MU-MIMO when the BSS has
full bandwidth UL MU-MIMO, in WMI_VDEV_PARAM_SET_HEMU_MODE for every
vdev but a mesh point, and nothing above the driver can turn them
off. Leave both off for AP vdevs on IPQ6018, so the firmware
schedules no trigger-based uplink there and stations send with EDCA,
as with a VHT AP. Station vdevs keep them: they answer triggers, they
don't send them.

With this change the same AP and client had no triggers and no gaps
in three downloads, an upload and two idle minutes, against 43 gaps
in 8 minutes with the unchanged driver, and the radio stayed in HE.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: IPQ6018 hw1.0 AHB WLAN.HK.2.7.0.1-02409-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on Arista C-200 and W-318 APs (IPQ6018) running OpenWrt with
Linux 6.18 and ath11k from backports 7.2, where the same change runs
on the C-200. Tested there with the driver loaded from RAM, the
unchanged driver first in the same hour, each run captured from a
second AP's radio in monitor mode:

- unchanged: 2,315 triggers to the client in 8 minutes (111 of them
  for 2 streams) and 43 transmit gaps of 250 ms or more, 37 right
  after a Basic trigger; a 60 s download averaged 148 Mbit/s and an
  idle client still cost a gap every 25 s;
- with the change: no triggers and no gap in 6.8 minutes; downloads
  of 316, 296 and 285 Mbit/s, an upload of 489 Mbit/s (407 before),
  HE-MCS 9 with 2 streams down.

On ath-next the patch is compile-tested only. It touches the end of
struct ath11k_hw_params, as does "wifi: ath11k: don't send the probe
request OUI to IPQ6018" (sent 2026-11-29); each applies without the
other.

With the same client, an IPQ8074 AP (WLAN.HK.2.9.0.1-02146) sent it about
3,100 Basic triggers for 2 streams at HE-MCS 9-11 with no gap, and a
QCN9074 AP on 6 GHz showed no stall either, which is why the flag is
set for IPQ6018 only.

Questions for Qualcomm: is the stall after an unanswered trigger
known, and is it fixed in a later IPQ6018 build? A limit on the
spatial streams a trigger asks for, or a fix in the firmware, would
cost less than turning uplink OFDMA off; if one comes, the flag can
go.
---
 drivers/net/wireless/ath/ath11k/core.c |  1 +
 drivers/net/wireless/ath/ath11k/hw.h   |  4 ++++
 drivers/net/wireless/ath/ath11k/mac.c  | 11 ++++++++---
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..3ffeb2e2ecb31 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -214,6 +214,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.cfr_support = false,
 		.cfr_num_stream_bufs = 0,
 		.cfr_stream_buf_size = 0,
+		.ap_ul_mu_broken = true,
 	},
 	{
 		.name = "qca6390 hw2.0",
diff --git a/drivers/net/wireless/ath/ath11k/hw.h b/drivers/net/wireless/ath/ath11k/hw.h
index 4996536fbd14f..88aabfa748f88 100644
--- a/drivers/net/wireless/ath/ath11k/hw.h
+++ b/drivers/net/wireless/ath/ath11k/hw.h
@@ -231,6 +231,10 @@ struct ath11k_hw_params {
 	bool cfr_support;
 	u32 cfr_num_stream_bufs;
 	u32 cfr_stream_buf_size;
+	/* the firmware can stop transmitting after an uplink trigger that a
+	 * station leaves unanswered: no uplink OFDMA or MU-MIMO on an AP
+	 */
+	bool ap_ul_mu_broken;
 };
 
 struct ath11k_hw_ops {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..c7f85030b6601 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3015,10 +3015,15 @@ static bool ath11k_mac_set_he_txbf_conf(struct ath11k_vif *arvif)
 	}
 
 	if (arvif->vif->type != NL80211_IFTYPE_MESH_POINT) {
-		value |= FIELD_PREP(HE_MODE_DL_OFDMA, HE_DL_MUOFDMA_ENABLE) |
-			 FIELD_PREP(HE_MODE_UL_OFDMA, HE_UL_MUOFDMA_ENABLE);
+		bool ul_mu = arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+			     !ar->ab->hw_params.ap_ul_mu_broken;
 
-		if (arvif->vif->bss_conf.he_full_ul_mumimo)
+		value |= FIELD_PREP(HE_MODE_DL_OFDMA, HE_DL_MUOFDMA_ENABLE);
+
+		if (ul_mu)
+			value |= FIELD_PREP(HE_MODE_UL_OFDMA, HE_UL_MUOFDMA_ENABLE);
+
+		if (ul_mu && arvif->vif->bss_conf.he_full_ul_mumimo)
 			value |= FIELD_PREP(HE_MODE_UL_MUMIMO, HE_UL_MUMIMO_ENABLE);
 
 		if (arvif->vif->bss_conf.he_su_beamformee)

---
base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
change-id: 20261203-ath11k-ipq6018-ap-ul-mu-0925a810948d

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



