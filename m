Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF3E606A6A1
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBmPg2d4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mp/lE9Ht;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWJne19k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=; b=MBmPg2d4VFfuKwj9tlMcGVEahy
	deJf8Qbc6DWObCd5GoyBEr+CkxT3diNbrjzDjNZWDALo1VwxSE3oPWfqTjIKz9Fj+4BVNeNqxRUh5
	ALeSILQz7P3mb2g8d5CYV78mXO4v4SPb0WVBoU3q6KoAYz4f4Vobtz792pSxU6WR+sCte29C7g8Dw
	kGOOADsI8jTbxLeCq9c4ZRRff1H4l9ykRLis1hIl5FuEseY+QRdO+TK/bX6v43phXBxbM5WqezEIy
	AccJHD24B5l5U4et1JCIYdwhKpPYmrYhDgZhPX9Y82qEK9c2dOgVzuuBzyyRCW6vDXdhTpum6BhHe
	3b0wKLNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO3-0000000Cf2M-1kxX;
	Wed, 23 Dec 2026 07:03:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO1-0000000Cf20-1HWJ
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:03:46 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41NlZ1584998
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygr
	xbsJsogs=; b=Mp/lE9HteLV1h+/BPXFYXBgtqWDLJCtbwz8hzqZ5Mh4RHpufX1h
	whxB5FenkwEqQ6SdBeLlMFzc1ORzOKosrdce2frHp2o5QLB9nawVqusXim3Wi0Rd
	piFfAniFiCjTkuHtyy5k0FVtZYIUTcf5cnmQO9Kd4X0DMEA69eekNuGoY/H9zg1T
	ROVbuqLb/oml+CUo01DLUrPgQHssDHd2fFD4tBdvEYJ4j5HTIZ3//0WCtZ7z4rUC
	cFFCQ9mho6ykbfDvFW/8Ar+JTg6SgDcVXsg1rtTCtcz6oOEmg/PU8vkyt0+Pif1E
	uT1sSTTeiHdGYhswtJFGEY1phchQybgcJqQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacaga5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so16626065ad.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009424; x=1798614224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=RWJne19k42IxGOeJ81+YibI+w/zl0d3TT0/vPShV/S097a9bFkm2UHJd9CABsdvwHj
         th1kGBOiJJbA5G4ohLTXE+dCg9QxpAyDKj4rJLVyCM9FWhdX/dNWlU46CKBizrApxYhw
         WNR6EDW2SzBE84QRmhtmE+fMzjaVVroYH3FUQvgZwOqMX1LVho98ZcH+o2dRG3ON6qlU
         i2ywJm3IRxzmVMnElSZeGSByAblmhn8YKhm9MgOpuWPzPPXMrEJPots+cs/NLZOFDC4P
         kWgLtukwdkE752fvxk/7JErXYEMPjgdlzGU/B89Bi+rpTW3tx2hv1i5Odo8oWz7rNS6M
         E7fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009424; x=1798614224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=Q4ecyUhuLhZqvHDSyLgEQooPkoUAijs+HkoTr/Hon4QY3UMx1zS8NPJ8CDyPHvYjlX
         AmUhyZiRgFuqf9PxaDNM6cheR49PJWgDZbdZ4wL0STZG4ufrA2PcQMlyOY9/9EoYcUBN
         zFAP3QbLEMC/c5aACtS1XPhMxR5L75kSUH1fJrxTG1cE5+G/6A5XkxuAD5vx5cb0lnJM
         qKLkfoWnnablXULPEOZnv5uU1whj8oP614nCXGcLWKVS1+oUxQ/0qj0XQJuV0jxEOLVw
         gD6T6z9v8CDHdXjDMqgBjUskv8FxKklfW7pFMvvtxMLDY/fyIA0o/h7gkSSPjm8HAqfo
         S7og==
X-Forwarded-Encrypted: i=1; AL+hErF6ccQZJaoWtG4c/dmi6Ddpsdi0gkDQuXYVpE1nYHssxFBI2pCihDbOiBPS3cxITvsrHSfoaQs=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+P3R6SC+XeM1zU1uMyza9Dz3jxgbgBz5DnOIDDhv5xMrvaXuc
	s1+OQThW2XRiWjv6yx8F/M3gMArw2M985Qww+3gKZsxq1Tl0HkW7A/mNfhs7TTI7JXX+6386ru0
	zHXxLromoF2gg28F7B3TRBghRC/PvsMhEf5vvWDMtrh9C95slMO/nq9RobbTrXOih
X-Gm-Gg: AZFdTZfi+IWI8bLMBlIiwhtPFC2P8v1eJkwJrhhVtoJ9Kh72wM+EDq+Z/8FEUtF9cfr
	Tqdni2nN45PsaButTaj24CDAaZ5jxT+jNObPkkKjR1twzHfn/5BXPuio0lM5AdKpiydFPIlODWV
	HXQr8GxWLfzq1UPZJ8DgTGzbsJvfimiEw9wgb63iEtFPf4dQADPnufL/BGxxuziDk7LnpQhHyVG
	7UodSOad2WOyGy6v1c92mYPsrZp740OtjtPnl1x0e5ATOfu4zko6X4AtSDmjDIhvzs3vHUya/mb
	udnqoB7xGaKVy7937dQutnbFH55rgF8frlR4weU3i1ROxfnG7zqHXIawBM+QOjOGOAJoYzCH/ig
	mUQpwtiF1qD0d85LS6JOEHve8Nivlp7zce73XvXxCuVIoio4KUODn5B77I+z6weFB9R2nqFxbtP
	t66xehjRaY9x7EmNt4VUAmzVB9nYG6LJWo7lpxniNDHl5F3io=
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr28972745ad.16.1798009423890;
        Tue, 22 Dec 2026 23:03:43 -0800 (PST)
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr28972585ad.16.1798009423281;
        Tue, 22 Dec 2026 23:03:43 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:42 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] wifi: cfg80211/mac80211/ath11k: enable DFS + non-DFS dual-channel AP concurrency
Date: Wed, 23 Dec 2026 15:03:32 +0800
Message-Id: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MgpUZJYWVbnJ6Kb7wv23Ukfs3ICaTG_h
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b7250 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=1e3UPj_5lS8DZDHHNV8A:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX08TptTx8RS1d
 c4N9vb9BfmFYOomKKtM25sRMyYBEdcHDuSR9e06zEVf0EsbgjVCN26FaArVIabNeDNgYpgGAANW
 pr5y+FwaiFTJLsyadB+YeGr8SYzIzSxj8MmnJ7WkWnfy4qQ6Oc2l12hcfwcqcr+GqcJ//5mr2JA
 WAflzdxwhiwFzLbTPZPj7LPVrLboHTckIyCqMza/qm+J3r20QJiYtwfa71jw7t4lv+GXl+gc561
 o5gGlpWzPHdbef3V3yu86jgc8+pdfxYpag5P8tC08xuFEk8Z4HaRRPS+P4HsJ0WoZdZ/c6eeI+k
 3gEHE3Jic0eBXe1xoph6ZG0u/w+Zi4EPyUkJu9/zVa0UnBaU7HsvtyjVK0Ql7znRKy1g/+sB5iH
 mt09jCg8aWnLepFXeEm1+LzSOFC5u6CWHK68R+O34lIh/C069V4O2aLmA/dM1sP2oGaVRAW6vJr
 JFdi8V+8VrLgFWA68Lg==
X-Proofpoint-ORIG-GUID: MgpUZJYWVbnJ6Kb7wv23Ukfs3ICaTG_h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXx29SWn0kFGdj
 Isa/R6NXuhL79TTyTtU1UxcF+hnqKmdJ8GhykIiG8J3jQOFV/L+lTcvXpaLMBzkT/aiD/HijWQ5
 gfs3MYk5TXCOxW++oiGM2timjTxRZhg=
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
X-CRM114-CacheID: sfid-20261222_230345_370587_8D01928B 
X-CRM114-Status: GOOD (  13.83  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series enables concurrent AP operation with one AP on a DFS
channel and another AP on a different non-DFS channel. The changes span
cfg80211, mac80211, and ath11k, targeting WCN6855 dual-channel operation.
Existing AP operation sharing a single DFS channel context is preserved.

Current problem

Two restrictions prevent DFS + non-DFS dual-channel AP operation:

1. cfg80211/mac80211 registration checks reject interface combinations
   with radar_detect_widths and num_different_channels > 1.
2. ath11k drops all RX traffic during CAC, blocking data and management
   traffic for the concurrent non-DFS AP.

The radio-wide CAC guard also prevents TX-power queries for the non-DFS
AP while the DFS AP performs CAC. Radar notifications affect all channel
contexts rather than only the interfaces using the affected channel.

What this series does in cfg80211/mac80211

1. Add radar_detect_chan_limit_override as an explicit per-combination
   opt-in. Drivers without the opt-in retain the existing registration
   restrictions.

What this series does in ath11k

1. Factor RX descriptor frequency parsing out of the PPDU status path
   so CAC filtering and RX status use the same frequency interpretation.
   Also fix the 6 GHz rx_channel fallback frequency.

2. Track CAC ownership by AP and retain its operating channel, so an
   unrelated interface cannot clear another AP's CAC state. On devices
   with support_dual_stations enabled, suppress traffic on the CAC
   channel while allowing traffic for the concurrent non-DFS AP.
   Drop packets conservatively when their frequency cannot be resolved,
   and preserve all-RX suppression on devices without this capability.

   Apply the same rule to data and management traffic, including error
   receive paths and multi-buffer packets. Deliver radar notifications
   to the interfaces sharing the radar-enabled channel context, with
   the global notification retained as a fallback.

   Allow TX-power queries for non-CAC vifs on devices with
   support_dual_stations enabled. Keep queries blocked for the CAC vif
   and preserve the radio-wide guard on other devices. The firmware
   power measurement remains pdev-wide.

3. Permit DFS APs to share one operating channel context, but reject
   configurations requiring radar detection on distinct DFS chandefs.
   Check the complete proposed configuration before channel changes,
   including APs that are not switching.

   Avoid temporarily activating conflicting DFS channels during
   handovers and shared-channel bandwidth updates. Report failures
   instead of a successful channel switch when an update cannot be
   completed. Advertise DFS support on the two-channel AP combination
   with the same widths as the single-channel combination.

Scope

Enabled by this series:
  DFS + non-DFS AP operation on different channels.

Preserved:
  Multiple DFS APs sharing one effective channel context. Validation
  uses the driver-visible operating chandef, not individual BSS width
  requests; compatible requests can share a mac80211 channel context.

Not supported:
  Concurrent AP operation on distinct DFS chandefs.

Patch order

Patches 1/2 introduce the cfg80211/mac80211 opt-in. Patch 3 prepares RX
frequency parsing. Patch 4 adds per-vif CAC ownership and channel-context
radar handling. Patch 5 scopes RX suppression and TX-power queries.
Patch 6 handles AP concurrency and DFS channel changes. Patch 7
advertises the two-channel DFS combination last.

Merge strategy

It is expected the first two patches will merge via the wireless-next
tree, and subsequent to that, the last five patches will merge via the
ath-next tree.

Thanks for reviewing.

Hangtian Zhu

Hangtian Zhu (7):
  wifi: cfg80211: gate DFS multi-channel combinations by opt-in
  wifi: mac80211: gate DFS multi-channel combinations by opt-in
  wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
  wifi: ath11k: track CAC per-vif and scope radar event by chanctx
  wifi: ath11k: drop CAC RX traffic only on the CAC channel
  wifi: ath11k: reject a second DFS AP on a different chandef
  wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo

 drivers/net/wireless/ath/ath11k/core.c  |  17 ++
 drivers/net/wireless/ath/ath11k/core.h  |   8 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 190 ++++++++++++-----
 drivers/net/wireless/ath/ath11k/mac.c   | 272 +++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/wmi.c   |  46 +++-
 include/net/cfg80211.h                  |   8 +
 net/mac80211/main.c                     |   8 +-
 net/wireless/core.c                     |  10 +-
 8 files changed, 469 insertions(+), 90 deletions(-)


base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
-- 
2.25.1


