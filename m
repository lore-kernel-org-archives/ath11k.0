Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E25606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 01:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=roE5KQpa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMa7ojIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RfCYBl1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=roE5KQpanqXxYO
	CZjv6KUvkFV4hqJVM6zOacMpHmUYiCNIHn6bcQeXF8UZS3/wTr78ELrSR0OFFESatQEQFJhMDjKCT
	nYiK3xNFW2N8Zo7ndnm58jt2ZVuXZ2VY+kV9S75CgIrDK/C/JuIsMOzTEnKHoIayjaQZ+W317e92W
	wScTFBChBwCTWj5/Z0wf3jfvArp/niZenA1203lKp2+HLDMVH1dzyJr3mTOtK6J24mBehWkLO2GFk
	KyEpCST66s22ruGkarXBQ6UVEEGUHFuhmYFpoJkTnUVAf1sBIblbn282WiK1Lphmva8G9yjaivCRh
	Hx6TzYhgqBvlaW3nr0tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wg-0000000AhZn-3992;
	Wed, 09 Dec 2026 01:58:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wZ-0000000AhWt-2ije
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 01:58:08 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk45r3325430
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 01:58:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=JMa7ojILNDsZEp47
	11RmpT96U0ZC5e0275NPS5z/VT6Sm0TVjVvWpvrvs3QBSkmWFGAg/QXHxhUoUTUf
	LJV029xlgsaxYwnV3xZMNCtx72dGr+6uodJMaAWVNd0/CRkWvr0Hybw1kvNV/Bol
	D5nRn3v6RImMORHwNad4wKHnp2LCOvE+XY9UpL8TiaP3eRnEpXho8O4O01/6+Ywo
	irk2qP4nt4zHwoIg3KaovE8W8hWnjrV1z43vn+Kz+SJgVXXT48fmxiZwZGjnJR4E
	Ehy83fVIbt35PzycTyAq75Z/JfqLdgPy8pm59TL/Ia3l1KUFw90raydcraAAzsXD
	NKY0Fg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh15j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 01:58:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso3831855ad.3
        for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 17:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781486; x=1797386286; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=RfCYBl1SC7koeB5yo4ytK9w5vGsV2ocUlKDpyz7YzUqdW3Y6QQzLXda3jNhK2au+mz
         loMjPz/jYs+V1xjFrrhNkqHxGCLHXkNa7GIa5cz8/43RMyhg4xsyrJE956M40KJPaIQD
         vbsZciOzYIXa1Zo4dhHryzJkDkDfnU5FKh6j/FonECO6WiXC0WcwqL0uZKiu1aadWi7t
         cidj+Er5/DO6v32yuWR3x30m9YbSbbykboJfRkPSV8QHJehbG/hWjcOdrPvvqqja+/xa
         NteNdo+7Vs9osc0lRWVyUdyiZUKESbI5BhJuh0jwZ22p2sW3eWzTw7UcA/3dlBwicSmM
         7PhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781486; x=1797386286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=vXlbLTQqCVwM47flPaWxvOj1q3blx+L/O/aavuH+BLdFBbmoYyjrQLJu0BPWpux4Fc
         RbFk28admzI+upvPr41dDVdqxxPbjbDqmrh+Znx/uhBDaHeoPHFw2OOrBVyq/J6KCPFe
         wq/HQD3615Tsvpnyh1MIpJ8fauDRFOj9BA+H6oEJ7HdIaHizE+uW3bu2nk9/dncRpaHx
         GCvm7MPn/0FFuqx9mrg7rTEn1Rwd3n1YXLhc8Gn1+BSVioyvqpdT1CJgmuHbQXWooVx0
         bidPp+dguJ0+nJOgOT5bM/rLYAE2ROBzvpJG68TY8CDvRDkUcOVCy3EGwTKs7Q0fn0J3
         36Xg==
X-Forwarded-Encrypted: i=1; AL+hErG9B8i2nJzabk/h0K6Dbj8Pnq+oIadqmdCRwM+vMEpWHWkZo7D18n5vbnkGtZdXl2FEH+PP58o=@lists.infradead.org
X-Gm-Message-State: AB4q+uF2ZGDYgs4R8FFfcnLydb8Xlh69HHfI2UGOMf7RPP6YCe7Ak50C
	G+mjqwdPz4NtlNxKAaCzbJswC5PRQDiZX/BQDkYDo2gDkMhzgYD1twMHvRiSblomKTyRON0NuqJ
	gS5hsTMZVrMrDKnmIXzInIVwdimugCG3UZrBdcUrQH0hTHischaw5YeUipbvDWZcWqXyO8epi
X-Gm-Gg: AZFdTZf+Z01pzXnUsYkcrDIaFFw7iab+ue1k/twPaEJ+zAXTXzglm7cujE1SLPf6mLi
	NS0K0+ymGR6kERRshFrTGnRG/BHk8EsyzUbTyCmS/DTOx2OqIaijYT1j3+XqGDeV9wh7KLOJPv2
	qUfACRmHY9JoGJx06y4uG+G76P9wuyhZRAopy5VB/0qKQb/mE9mnkst8RXZyfIGGtIx3MdFgTlO
	kDJgr2mksuAwZelqKx45Zu9ZJnSuJRHtdgqe9A09wq0H3nqC/YXfbDm0GA+Tjq+fDJDqv02aZ9Z
	FrZxedim3hJfOzTdeITCkwgnATaAkM6THkQvnHY4mbwRg6q24mkcN8m/akvwCNEiO532+b4uS9U
	wKbFuF9UFU0/ZjCLLfnnpsh2Z386km5ic/PnhiC9eq4GeSxF8sqyXDU4VfpYJXCKilOFX0vjmdG
	y/nKTaIBE1/hUgfJD4ISDIwOBGc2Gg
X-Received: by 2002:a17:902:f552:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f42c59bd7bmr12564985ad.58.1796781485664;
        Tue, 08 Dec 2026 17:58:05 -0800 (PST)
X-Received: by 2002:a17:902:f552:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f42c59bd7bmr12564745ad.58.1796781485163;
        Tue, 08 Dec 2026 17:58:05 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:04 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:57:05 +0800
Subject: [PATCH ath-next 2/3] wifi: ath11k: factor out filling one channel
 of the scan channel list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-ath11k-sync-regd-v1-2-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
In-Reply-To: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXzwa0NFY9g46Y
 cnCY6XvMHRHM6O8fiyGJKc8aTyOqYsY+oFaJoo8Tdol1xNjIJIHcszq9bMFCqrXsRu/GhIzAZax
 OEdHUhtTF9eWjvvvUWjk4d+I5tpYpqL+SVr4Y9nRGaPiDiPYF2Z10O7s4jASUfWFkTMbU1/Dzbd
 LwVaLMs/LQy+9t9tomAp8g9SdKmt+TIxOG5YryWw9cVoaQLUPJgZj+twb/WTIpR55N0dISeZTOo
 melOWU/wrle7oNtqZnNlSiaxAiPwEBh2qNqm7a1uJV3EROIvtweYoHivsVFMfMQltNnRuP75oDv
 LiClfeGEY1T87L2SzpJ+2DVDxXN2WzFp1R3tmNYAVtA4gpoTqlJS+LccJKo1xggATgONtTJNwYP
 TOKNobPEvZoFEyR7zG6+81rl2DSC7Q8pswC9ZtgleYkUXpsLr/udlSc9IfTsmix0pKIAxudPhbs
 BV6f1LFuaDp6oYKTDXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX6Q9RzDa7kCtF
 JF0tlURTMuzarD0P9K89EeRcYXmOhxvIeWyhb64rlC+HdPE8CXYO68bX8XnV+ckRlXtRk5FMVxf
 EtBwbYKbC43YfuYw4hQJYu0ChLW8tRA=
X-Proofpoint-GUID: LG8qH4PL-XaOxmWXSabKalQQy3loDR5A
X-Proofpoint-ORIG-GUID: LG8qH4PL-XaOxmWXSabKalQQy3loDR5A
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18b5ae cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=PYxnsgXHYamFJtHWfjYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_175807_812235_A9680E16 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_reg_update_chan_list() counts the enabled channels, allocates the
struct scan_chan_list_params, fills one struct channel_param per channel
and sends it to firmware, all in one function. Move filling one struct
channel_param into ath11k_reg_fill_chan_param() to make it easier to
read.

No functional change.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/reg.c | 56 +++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 3f3273c5c87e..fc1c0b163a25 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -117,6 +117,35 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 	ar->regdom_set_by_user = true;
 }
 
+static void ath11k_reg_fill_chan_param(struct channel_param *ch,
+				       struct ieee80211_channel *channel)
+{
+	/* TODO: Set to true/false based on some condition? */
+	ch->allow_ht = true;
+	ch->allow_vht = true;
+	ch->allow_he = true;
+
+	ch->dfs_set = !!(channel->flags & IEEE80211_CHAN_RADAR);
+	ch->is_chan_passive = !!(channel->flags & IEEE80211_CHAN_NO_IR);
+	ch->is_chan_passive |= ch->dfs_set;
+	ch->mhz = channel->center_freq;
+	ch->cfreq1 = channel->center_freq;
+	ch->minpower = 0;
+	ch->maxpower = channel->max_power * 2;
+	ch->maxregpower = channel->max_reg_power * 2;
+	ch->antennamax = channel->max_antenna_gain * 2;
+
+	/* TODO: Use appropriate phymodes */
+	if (channel->band == NL80211_BAND_2GHZ)
+		ch->phy_mode = MODE_11G;
+	else
+		ch->phy_mode = MODE_11A;
+
+	if (channel->band == NL80211_BAND_6GHZ &&
+	    cfg80211_channel_is_psc(channel))
+		ch->psc_channel = true;
+}
+
 int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 {
 	struct ieee80211_supported_band **bands;
@@ -167,32 +196,7 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 			if (channel->flags & IEEE80211_CHAN_DISABLED)
 				continue;
 
-			/* TODO: Set to true/false based on some condition? */
-			ch->allow_ht = true;
-			ch->allow_vht = true;
-			ch->allow_he = true;
-
-			ch->dfs_set =
-				!!(channel->flags & IEEE80211_CHAN_RADAR);
-			ch->is_chan_passive = !!(channel->flags &
-						IEEE80211_CHAN_NO_IR);
-			ch->is_chan_passive |= ch->dfs_set;
-			ch->mhz = channel->center_freq;
-			ch->cfreq1 = channel->center_freq;
-			ch->minpower = 0;
-			ch->maxpower = channel->max_power * 2;
-			ch->maxregpower = channel->max_reg_power * 2;
-			ch->antennamax = channel->max_antenna_gain * 2;
-
-			/* TODO: Use appropriate phymodes */
-			if (channel->band == NL80211_BAND_2GHZ)
-				ch->phy_mode = MODE_11G;
-			else
-				ch->phy_mode = MODE_11A;
-
-			if (channel->band == NL80211_BAND_6GHZ &&
-			    cfg80211_channel_is_psc(channel))
-				ch->psc_channel = true;
+			ath11k_reg_fill_chan_param(ch, channel);
 
 			ath11k_dbg(ar->ab, ATH11K_DBG_WMI,
 				   "mac channel [%d/%d] freq %d maxpower %d regpower %d antenna %d mode %d\n",

-- 
2.25.1


