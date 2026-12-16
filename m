Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67071606A683
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAHjWRY6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GnYIoKgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evEUcYwC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=; b=sAHjWRY6SPniLv15+bf6H8o9ye
	Ii0IGGICm5s19RjLpMIZo1r3GRYHe2SNFEdqnSW+SCLWxBBKEAsDXK1IcZCSw2+Jm19+BprcOYL6a
	nraSrcVS28Ah1O5BUFkBMWK25W1x0sazTi4kcOAfFeTMnl3xDdE9H98gF0f2hZu1k5BpZFModwNJb
	Ab17DO5Reo0cfe/Ir7CMitwy8wKxAxPk0HYYhJKGL8M8wCmgZsRG4ufVaZWfR4+WNdJ1ZZZKxTazc
	Jo7keNSRi9629VMQjFYEhCOsW5YZttqOsF7Q+7IDI8j0HbutBtT6NcgpCaQHxChHQdEOiT2LYt90w
	nZu2+Lrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY0-0000000CTtK-2HRv;
	Wed, 16 Dec 2026 05:27:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhXz-0000000CTsQ-07Zo
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKsV1573674
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygr
	xbsJsogs=; b=GnYIoKgN+IKnwybV308dJtDC4izhyOs5rEAo5l0cPLRootS9MDh
	MKI0JiqsaLiv5H/ZW9mJZqlggBsxRaqJDkcAZ1wOZgH4KSXZKHaDQXK3RubraUjC
	ek+GrSOpciBfu76uL2Vb8Df1rQia/csJAG2fZ2EIu6ur8CQKMIj7LOlcT9Qo+o0O
	aLcGA9sd7fO1+9gI4mwdVU9O1MkFLxzW5/TlWajRAdCOGPhptIFvHoEKEoZQOuL2
	gHHOyy9LCMJLVqg87iu8AjFhLjGBhOOeFSkhjSJ9pmVHU3D8kOhrmXXX8+Ow0PQZ
	P3TmpyjDoAUYd47wR198fIqEY0N5U7zKrXg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8u29b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso1116252a12.2
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398844; x=1798003644; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=evEUcYwCVRBDpdyr1Ex4gl927cr+e82c88MrGTXxgqwOg+z6GKwuYmssezgZNAhT/Y
         Rf+o1Y/qbayQ0nSAfj6V/ou/+sGuJUUuRDqUtrRaJUOQrcajyA+k2zzczM/eBL8FnavA
         GfZN1LSxa2MMC8TSAfZvM2VZKNGI9sqSCLmJ5eLtEuBz+yppEmOV7c4OyOM+qHM2+RT/
         P9lHp1GiJi6xtm0VK3g+uv7NNUHPxCljxz4Up8+V3gPOzywuQY3hMKIT124w6SlrPJXE
         O+AmA2gq0wb9B1cH6WCkmEr3uQ8kErba+xySGnbGjYA1MEyvVMM9SVb6vK83Y79SJGc3
         63kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398844; x=1798003644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=b3LJ7zr9Q1SvhFmAaKmCfJzgneEp8ZLYg2s1MlMWeFZJ78ZHhQs4DUUo245DfNwiDy
         bpdXVZXLA08IDfzigw+UGrTD5O0FAQmd+Ffp5UHqOroy5y3cZHqgeMMPoGkolIwRppWd
         +qhrHAfnYaxX9Xbjle+2fFGua5b6q7umEI9DVGnD9Uh6dNw28BAqg8WvuUlAh9SbGcmG
         NAwHMiSTJ/UwwTUt+iVDFgpHbbcjO7IrCJ+UvxDF7yy1i+xTW2yJeLv6KUdSwMNzPGEU
         zhxR0WmdClWdWHhnc6MBbyw9JohWJBH++9aa7nYYbYvNUPs1pl7332DWSIiYVPDsI+0/
         bbpQ==
X-Forwarded-Encrypted: i=1; AL+hErEIVdNLVYJpJuYzloznF61WXLQOVOEIaguoYRthI/L+z3AstEy3HUmSld2WIHq5TOJLOZbKNGQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqtx2WUCZQBFNxbLwfNZTbj8kW7qtUWyDGMY8Q5Ww6BvEP1e45
	btRZYDWPVkjJsWO4Rv5v8jcsV0DNZNyLwG9/p5ePX0n/pJAKzCdXdvkSmgNGG2rH54S8w23x7Fw
	uGqo5coJKfmI6aNZfyR0/tel/OBrCIAacsyGXRKQjBkPmS2jmkmn3npXlm0E6Nsfo3DF6pl9F
X-Gm-Gg: AZFdTZeREcgYbwp2Ibv/rm6AUPf6tctFi+xCPevC0YcfQFhnDODmf2m+G2ZvTaOqCd3
	WzdWe8Lz5aFt3Yrtn9FmDkb7CaD6l/vMVO8mmwoXzaa5kIAVhkaVGIqvVw6y47PNgS/LbYLf7GK
	gz6kjvdgx/IWuHFW4cF7KwTcTHx2ROzfAp53NoQbchLugsvxDwGkn/YJMevE8gMFxRJzqLJ198Y
	WuF1mfcQ3hdhRhR+acU0x3wyAQmkYJLUibJoG+Z3UTmLXzZmwGivUBbmKOn63hU9fkbx5CvQHWZ
	7Xj2apWdWiGb3mRy11uRNRKuCVMPz50YoyS/JHJXJRvpt4Cuekybb98TvArWyKnylGWdWWQeHkr
	aOvf0ea248oPP50d/Hot0mZiYCSMotkf1Mf1OJkPvQoYE7+XSIJ7J1trHeDan8rI1PjdH4QRDLG
	+uGyDsSv6Xm9eiVG7PKXeJb6d3Ig8GtyAZ7CbHGINF1x2CZ5Q=
X-Received: by 2002:a05:6a20:e212:b0:423:e406:8b0d with SMTP id adf61e73a8af0-4282fb07689mr1412241637.16.1797398843565;
        Tue, 15 Dec 2026 21:27:23 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:423:e406:8b0d with SMTP id adf61e73a8af0-4282fb07689mr1412219637.16.1797398842903;
        Tue, 15 Dec 2026 21:27:22 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:22 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] wifi: cfg80211/mac80211/ath11k: enable DFS + non-DFS dual-channel AP concurrency
Date: Wed, 16 Dec 2026 13:27:11 +0800
Message-Id: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b22213d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=1e3UPj_5lS8DZDHHNV8A:9
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: Z1h1hwVA1mhW2r_N5Dx6Q-1IiPSXoaw3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX96F/5rkvvgAl
 hO3IKilURUtddGEaWWc7Vx6P2+nCKVNsR8j7zPoiF2Ra2ZXcV2eT9GXrV+4A81bdLWuaXeizjPy
 btZYa/zHsEfCJPgoiDJe/B+CRgDTM1k=
X-Proofpoint-ORIG-GUID: Z1h1hwVA1mhW2r_N5Dx6Q-1IiPSXoaw3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXwKjVwk5OKZNa
 KuYL7i/gRzyMjyFBi26VOrpKnuyT50Q4jdtHmDlnCs5nJOrWAE8bi94TGvWM4FRwl9XsIb5MVCj
 usiIv6akHJC7yCnL7bBVo52JV6Wtl/S6ol7flioXxwHcM/7sd6xcX4iR98jliO0KBH18z+I98YT
 dfJ1bKmQ2X6VB1+TIWQjST7GSIaKqR/BayzcftPrOQ6eqqkcKJpADGzpy8YVkIIDRF/6IQYm5O0
 s5KUVbWHNrP6Lizm92dI6BkbvXAdU447AOo91INytocnF09FrYn/UNPkt4Nyn5KiGnEVU8KWV4v
 GHRrXUij6r1QeGfaqIsKEKpNDf1loBAvklXYRBw8sJCNrv/bM+q7CWlm+90FKwB79K069PIP7NJ
 bct4AVd2K/L/JHTtVftkPxDKHDeguchDMM5+EoGUm4ogvIFAOPvqaID6DrB4Sr8Z2O4xf5HiSq3
 uAL3ARe2RQ5gNtk2puw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212727_184017_54D726C5 
X-CRM114-Status: GOOD (  13.17  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


