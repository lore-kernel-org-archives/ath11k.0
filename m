Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6815C606A32D
	for <ath11k@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CcvRiR3Q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnbQt/g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=emGpSIj9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=CcvRiR3QlP8DGx
	ughU+5EHmKZFXMj1nuOGy99vQRZmmkjxEIBNp+5hisc3EvT2I8/8U5rMqSOqC5gTUmFl6dJ5AGIYZ
	jis2Eu9XuYvBP0eri7jVYOicIyMyTlLVSE8DbV3n0GRIQOAXgVz+SoI300BmQVmv2JTcmnDYO+/2k
	e/3Z3WqxBJoHDc71AAIt9u6gSy8Fa9pUvTkui8zmLXYGK8nVhXOmxoFVJ37dDtgpUhzBLH1NU9TFW
	fLoexOYQD3G7ahQ/sguhj1wjNxu6Dc66BE7u13/v+Bo3iuNWuBeobfGzI8bvsiCQbERwbFcFo8ZZR
	pZU8VOe6JgFljnrcV3xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTaC-0000000Dffm-0KnW;
	Thu, 10 Dec 2026 02:08:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTa9-0000000Dfe3-11ww
	for ath11k@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:30 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LaB29724975
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=RmnbQt/gaEQJb4Kc
	M2xAlUDn2dUVj6ICnz7PsV5l8aGqSAwKxKKVEQNu4sTo+6AFcVltCy9I+Co5YLk9
	aK1XEaSoKpELubk2HcVUwwuVZNWhp5EhKPJU5zAZ0dZUSdC3CL+yDoYEKQobb61L
	LVmNSGRnrO4rFdr0eVrTftZnXjlb9se2wPaEKNI7lsx4POQ0MhdykatqJG4QnCRp
	zBe9BJz81QERYr0kpZbXBtqdnCQxzdhhgAx38QuqxMqG5vKQcGOOpVNVSZuWSuGr
	42kyPLzKVNwxBb038L3WkyGoc18bkkVBjDjTLyY9V9lGmXEho4cFSVpGjQY/FXuR
	MeyVxg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bgem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:28 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1210696b3a.0
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 18:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868508; x=1797473308; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=emGpSIj9U7fCEpNj7uevhTbAZg96BsA6gStD1Uy3XkU9jSfKvthcUx81vZtpF73HJa
         gz07NeDsBVPUYvLP43x9b4ILjLosUTfkBbZp7uIHLNtpAuxw9kyz1/4c9ppdGLYWeNoO
         Rp0qr0di+L0tBNwdX7exSNeN+tnPRseGyOHIszGx37RQUD+G0RNW7trMrUpseWyQTu+h
         OSYj8tY8AxYvkZReJFASyzbq0kEoBxz82OuPYS3okQ82bkOrITWuAC0dW961cMjsBp60
         0neyUccj/rrRd84KvW71ukOO0t0gaT4c6Jz9D/EMi/7QhXo9nWiUMFYFoaTWJMUJsgl3
         0gcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868508; x=1797473308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=jXBLTjRx/DNDB2NIQ8nmZmqq2GZw8EjApyYF0bHWRPoSjvEwoeYmqDZugfx6Vg0zh0
         Yt1H59qoo8PrxGNZC5giTU/CDVQiab8QR+zlqlkqBErQEzKq5+wM5OihQKWL/xPMqsmW
         XZUxpQ8bcc7ZCA43vNBBwuPL9LMDM9zMbe5iFp8pd+p2Eoog4mSxOn0Vcmq4Oa6evAP8
         bywRugXw4j1U2s//lcfkivRzwap0FN09+xPWqShEDq2hFJ4lBtZ6F8O06qWWZQ3QNh2v
         +K82BdnlYucco+6LMb3snily3CfuA5lRYaU04Xf8fvU9UfO3bPLTrU0M4UpYNQZztOe5
         hRVQ==
X-Forwarded-Encrypted: i=1; AL+hErEz0a/mFB9jxi66Z9Cwy+ZNsqlqShwri+oUzHSw4jlu49CbmTSPZLLxmRsIb3NVzQ+wWv3LsRw=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkY8N1pSoRsFZSqAuaFi863Mar8bjg3fsopOJWG+22YdmA42fz
	2HhmC3e4SpPImRJktitCMSy4DOoxId03BYW8Gxb164aMRvpLuHXq6fgbFhT+PShNkn2/yxcn4dF
	oiTLpoTmuDgccRfUdJyAWdGQaSQwuZv93R4ll9ubc2OAJUWnWlh3fFpY63PJoFASX
X-Gm-Gg: AZFdTZdVzv5mlgANzG1WHCtDHVAqNU03UZ7dDvc7+8d2X8Vf+fIf8sbQc0aWIEK3HjZ
	1tDRv8pNLgH4Zxc0FISH8fzRmgfJdhHsHUM7oG0BRaKwFTeGnE+A05V35S3LOKaeiLPycpJCftS
	MAi6xjWGT6DWiDgQ8LNaBWkhT4BRZOYcm+myEQzWjWIYhK0/kc5Gl9tHogsS3+e95CWYi7bubhK
	6J2MIc+JChl+jw2KUk3yZcpJJNSZRfi0PeXmRIJ4aqXVYmk1/jbrGTqQ/50o0QfOAKjbYtivaLK
	R+yy/7HA40rPdUY6ZlSoXTgo7BNNWVAk+k1eCLlWhvRXq6j36YDVmMZB/Gfd1yj/BRJiFVz5p1X
	1sbM7qgU6NK6ab4Xyi887qL9jLvTced6mSPvgE5mj6Tz7/N3j4yutUdr0PvND4+ZbC7fVc2JWaO
	Ty3L94obIvgLktQztR3fVjuu5sBb8F
X-Received: by 2002:a05:6a00:1d15:b0:8e3:d926:3be9 with SMTP id d2e1a72fcca58-8e4fb9a4890mr4513783b3a.28.1796868508080;
        Wed, 09 Dec 2026 18:08:28 -0800 (PST)
X-Received: by 2002:a05:6a00:1d15:b0:8e3:d926:3be9 with SMTP id d2e1a72fcca58-8e4fb9a4890mr4513774b3a.28.1796868507578;
        Wed, 09 Dec 2026 18:08:27 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:27 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:17 +0800
Subject: [PATCH ath-next v2 2/3] wifi: ath11k: factor out filling one
 channel of the scan channel list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ath11k-sync-regd-v2-2-6b9a4f6cabeb@oss.qualcomm.com>
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: sLdQdVjqz1RrLthOP0wcTDCkvsx70c6M
X-Proofpoint-ORIG-GUID: sLdQdVjqz1RrLthOP0wcTDCkvsx70c6M
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a099c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=PYxnsgXHYamFJtHWfjYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfXz3t1teA5xnPP
 m2/Eo+N7gpXbrzriE0BSIhchJy06cYz/TWWnoXSNa4tRvopScu+EwjyAtyLqe5qvhV7jMpcPWqM
 VLHkrE0Tft+yAJmuH2Put8JhvS+WcVQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX0txlXGeV+lhF
 uVTr5NII2aUewqTNOdSJi6B+zi+vosd4epAxFs22WqAXV7B1nLyM71bcLYo+sSiHLe4yZKN1YH2
 TzJmCm9Lxpg4Mj9UnQg+Pbfjits/olEtbrI33UpXnm7N7cmNNy0Nk3MFtXI47Vl5ZtDGYXFQANU
 IudZq3ah7aRnoq36wRk0L55lH1ntJmCXtfuUP/zWJyCBsuuR8UifZ2+4Gjr+xV/02YZ/r+B6zVA
 ZDNpSg79j1QtzWQT456oUZcMkwQqFP9bcPQClLwMXQ3RSPXlPOe5HsfZxfZIEgcaat9insh7pmo
 ixHnmjZ1E+QR2HVnuwefnyz7UcB2SkpkXL4BiPqVh9BwQmf6zl+D+NBtUABQEuVKhdCzmofLrBm
 tYqNnfDGJCw8nW5y8l6dnX06+TaH5oecXvBaPsJuqe6Yczzg2i+MaXay25/rT6W1aJ4NQ0Prn2x
 izs/ooryNBjU+D5utUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180829_454666_4F395F20 
X-CRM114-Status: GOOD (  12.66  )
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


