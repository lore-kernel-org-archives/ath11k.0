Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B56E60A2623
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sW+cGN+z;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V//rb80G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=; b=sW+cGN+zsSzhTIpACpuXJErXb9
	V8OxmmbjY9Hjnz1/YLY/tOJotkJn29tGKeVLkZcx0VtUa2cvve0q2u6MlCDrbXtmvuj+XLyn0IiNp
	DjPUOQ/6oVzVrs00dVw3kYvwWKgpZDZFzh6YRAUsNNXQtJ1IIpbBxSiV5xEp9rNsAC+tIRrkXljXF
	gkM/IgdVc14q6wzbbzEAqGYRf2v2STt1MVKJi9KJdX8PMdQNAgJ3NZdAtgAdaP/yqutIEJbdxT1ge
	+J+VEt+6SqkzeK1uTeQkd29Z9e7l7OiMSGH/rtR2QSo8kVcQo1u9UXFtXKEsySTDVvtJpmXIm683R
	9UkIDYgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMd-0000000DTNa-0rM0;
	Wed, 23 Dec 2026 13:26:43 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMW-0000000DTLR-2D1e
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:41 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c59fa9b695aso135339866b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032395; x=1798637195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=V//rb80GvGybGPq4FqoLFqjRcj3iZxfnhgFiVoVgePSMTl4cWF+EVconvxzVLd7ZGn
         bIbJx9MJuecghiE95BFo4FizeLwwC/qajYX9MxFK75ZSBcHVObRmRQdAyMF+piuB2SOk
         TFIheG9ezmrvhrSKFlLVnODFnh/MHH+dYMhwXImi0d+ki7ku+DOv1UrGwj13zc92vLfa
         0xySCNmu0qbZ8FOKEd+OzipdLh0t5ODAutMSU1YU6ZsV83hEuyLyDzkAhfGB3XOEo7of
         oOQYtqQsyBFanH2VTbw3e+zbRihZn3fE5IWvzyQnvEDEarT4CMqIvJ25d2rbh6G5u/IB
         rwPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032395; x=1798637195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=W1/jkg2XYOwgWYx+j+QZieEMcEnBPHJc/uWqM3rgJOEASlLpR5Xt87uXpTYSjsAuuV
         FjVNIx+6v3Ywvm2Ft6BMnQFZU2ct02NKaXrRzHxvMJHbkYNrbE4jLG3KVkZ0QT10QAYL
         4ezbyLO9jC0sg/vJdx4qW8EJ9EDn27scg1p3sDXx1ZcDiT7CO/w/xBbm87Mhor0I8p5u
         ip6+dteTLZcdi5AiEg6S8yNX/unBR3Z0M0stCJpizBrOGJyLhgv2X/SsFzK3KeVep1lZ
         zP111CksyPqsMdYjKpdxRrWjdTYzlg7Y7whwPeok3C1KXi5KzL+q1yTKUaY1Uhd2a+aZ
         Erow==
X-Forwarded-Encrypted: i=1; AL+hErFqIoGDJtANpFlKsZGhxzOXBL9Mor1oRwWO/vY+WgU2Fsnv7Cjep+wIwdn0nz83YuyPgO28voc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFKOhxqoEPzwJhrvXzFktdMWcDnPL4Qf3+tKOPBqrEdrT+xNy+V
	5t0olBTNJGH8ER41TpomGramWIjz7px3lSEZpJ1FwA7Yudt2+Z0rx6cnK8OP3C7DfQ==
X-Gm-Gg: AZFdTZd3wk4oc71ag5AXcxS0tN51c/wbfZSQgdqq5kG3dJZslsfXS6Z6ZWVQI8WPtjm
	DMHTOqVH/csM9P8T6OFoqZlt2H22nh4fQGYz0xGJYmKFCgvJWBimz3LTrtvN8qrR9VQj7U3udZ5
	uXrseJa22tuY1QAyiyv6DVumuzDKcVRvLac/DGass2Uhb++QYH1Gl73tov7u147OI9Ff7oVELaG
	sq5hjSPSS7osdo9oOErFX4XOG+SLGayGBnJD9J50lQ5WUUMmPHmIq5tWMlhaLQjlcfcSHKlM9HR
	+WKgiwOmJKhv7kyzoNtl6sYhiljrb8gMQvGQjz9YdKIDUwPavQRbxsQeiAAqA5652rgTCn6duKv
	kOSJaI9SOVDWNuFwItyexizQDk5Dbu6yC9biGXaVVORB5fE5XpR6jg4KPaNgRAG6iSEcjHVNRKr
	mj5tcEB4TnCkQchgBCIwtJkyxLgaSgx2hivGbkitpwTuTlBJG0TzmL9KYRdhf/2EBx42UtI+ibD
	H1GeCR/3xMQD/kniyCiYUqd5fPpv7oFWYJr+xh3P/3qVHTsaPNtytIwRkt2tIA2zEuwFCkr9xu5
	fwI51eQ+15xsivGMID1/5GS30pVYxBmT53Z/Eo+hoUhY3INnIOcTjzHt8MZHVVabpTcrD2wGxoN
	B7FicLgB7rJHilk6OXWGjADTn/vQaLrfPcxejCUESkwV3LGJe5/ZcB89NrLKFLzyUMj/zE6eZop
	p0/NLvqB9aZ/XxI70FIlAfRbYE6DWBhyF9rohqFuCxVdKDQC1dOiSbf1YWI54suj0saEHbo3vOT
	V6KIWRS1wSBlYVaH8Cm17yR+YcWAF4UczOvk0vt0U3wtlFN1oQCbWMeg4ybkXbn0BKuJXLL/NeM
	Omj8zt5XlVH/12bEKR+s3c620TlWuVlvZg==
X-Received: by 2002:a17:907:3f9b:b0:c56:8acd:e851 with SMTP id a640c23a62f3a-c59ea5d8ac0mr378622866b.5.1798032394590;
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Wed, 23 Dec 2026 14:26:19 +0100
Message-ID: <cover.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_052636_599485_A497C238 
X-CRM114-Status: GOOD (  16.17  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of four of them, found by an LLM review (Claude) of the code.

1/14 and 12/14: a frame is encapsulated a second time when it goes to
the next TCL ring because the first is full. In ath11k a completion can
also find the frame before it is set up. 5/14, 6/14: a peer is read
after the lock that protects it is dropped. 7/14: a completion that runs
while a station leaves can use the station after mac80211 has freed it.
8/14: a station whose vdev start fails keeps its data path state.
13/14, 14/14: the deauthentication of an AP that is taken down can be
dropped instead of sent.

2/14: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 3/14 and 10/14: an
entry that is not the completion of a TX frame is taken for the
completion of the frame its cookie names. 4/14 and 11/14: the TX buffer
of an HTT completion with an unknown status is leaked. 9/14: a peer
unmap event for a peer the host has not deleted frees the peer while it
is still in use. These six and the early completion of 1/14 need values
from the hardware or firmware that no released firmware is known to
deliver.

I ran dp_tx.c, peer.c and mac.c of ath11k and wifi7/dp_tx.c of ath12k in
KUnit tests with KASAN and lockdep, on rings, firmware events and a
station teardown made up by the tests: 20 of the 30 tests fail without
the series, all pass with it.

7/14 was 9/15 of "wifi: ath11k/ath12k: reset and teardown fixes" v2 [1]
and replaces it. 1/14 moves the lines that "wifi: ath11k: dump TX data
before DMA mapping" [2] has as its context; whichever is applied second
needs that adjusted.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 1/14: new, set the frame up before it enters the TX IDR (hosted
  Sashiko).
- 3/14, 10/14: also skip the entries the WBM marks with its internal
  error bit (hosted Sashiko).
- 5/14: new, read the station under base_lock (hosted Sashiko).
- 6/14: new, the same in two WMI events.
- 7/14: replaces v1 4/8 "wait for the data path before a station is
  freed", which waited for a grace period per station (hosted Sashiko).
- 9/14: mark the peers the host uses instead of looking them up in the
  hash tables: a band change takes a peer out of these while it is still
  in use, and two peers can share an id for a moment (hosted Sashiko).
- 10/14: count the release source in one place, for every entry (hosted
  Sashiko).
- 12/14: new, the retry of 1/14 in ath12k.
- 13/14, 14/14: new.

v1: https://lore.kernel.org/r/20261218115251.1475297-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/20261219055956.3803827-10-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261130103746.1072617-2-ooonea@gmail.com

Julius Bairaktaris (14):
  wifi: ath11k: set up a TX frame before a completion can find it
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: read the station of an HTT TX completion under base_lock
  wifi: ath11k: do not read a peer after dropping its lock
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status
  wifi: ath12k: encapsulate a TX frame once when a TCL ring is full
  wifi: ath11k: send the queued management frames of a removed interface
  wifi: ath12k: send the queued management frames of a removed interface

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 115 +++++++++---------
 drivers/net/wireless/ath/ath11k/mac.c         |  25 +++-
 drivers/net/wireless/ath/ath11k/peer.c        |  27 ++--
 drivers/net/wireless/ath/ath11k/peer.h        |   5 +
 drivers/net/wireless/ath/ath11k/wmi.c         |   4 +-
 drivers/net/wireless/ath/ath12k/mac.c         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |  65 ++++------
 7 files changed, 132 insertions(+), 110 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


