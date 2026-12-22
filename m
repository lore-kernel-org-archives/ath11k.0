Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D74606A688
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wwmbmilK;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KmiBq0Xu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=; b=wwmbmilK8jQveWw3qmOS6k8co2
	1o+R8mmyDQiVhiA9nCgSJI/ltIVHJt5kj91Uz0pbOZIgMzttTldKV5jVK4nCxZ/JcJChzyOwUOc9K
	EuRDtpLkVHlz5tWOUuw4w4jvwSMUpACax9UeTDSfcTc7O9y7aoNWiDg/Q69b32NYKoVewOcdW4mIY
	evaPIJ138jkxHD4YHRfTZT2Lch0+ZfCmLY5aX3/NfqChldx3B+J+CQ6n9dBqclatqiYY7Bg/3ngKm
	gL+5KS9slRAA6S9aBYl2Nds9PC/qwmHePhSuewBRm3r5bHiJU/1mGBLRZZgeNkgQNAji9r0AQ28La
	Tv7uRaVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg892-0000000Bgmq-0LXZ;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg88y-0000000BgkN-47AV
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:42 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c567aacc198so214582266b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977739; x=1798582539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=KmiBq0XuBWsmkPn8RodXC00UD6IUgX/a8QBkcIUjNzXKvjMl7ddChACiNof4pfTnjf
         4/jSdsfJtAqVNC7H4KiC+QaIucTL0Cw/Gea4n0UQHXCL3ZAzsmPi2/btnRG/bPoa+6oQ
         KckC70cLNEGv+uOl3MimdgEylpc/BMfzk7JpkoFsyR3doFIko28q/x0X5ukca/jMMRc2
         TbkQorcZkS14a69OMWPGxVF6yV/Ysxdl7pf/qCIIZpDrIMuhRBoO8BUv8fBl9D4gB7CQ
         s9EF4Ap/d68bnG8hWbe1RP/avAGs6dTq4jTGckBWYrN631412rrQoAtcDk9cJxMpAuSW
         F+Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977739; x=1798582539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=ClnqoV6fi89gpAVcMQwJ1lT3GPMvtf/cGHkkLiRHwFzW+DNR7aftyFgA7jfBF3nntv
         lHItev3x7hOjijIp1qvdlGN+M2SGxfaupAQUGrHvSO3cs3xOXZeasvIiJ8kMDjulZWvu
         9hhcMHLSp2OxukeuCvDpQACbHHJtdtrCORy2xbKvXxtlwaiSegG0Q5TcO7EZuq7kEEQ6
         3Rts+4fX4SAycxmNyP+sZ5/e2v0/Fhn8zSMJBCXAN95YkvelHLPi9ceRv4h++W0WzAKw
         j9NeR3+QVxLvwEuboLAyh78jEHb9u5nHCEY9g6VOABDP7ukjx5InN6KebyQS+2thN6re
         XY9w==
X-Forwarded-Encrypted: i=1; AL+hErGJBFJYd3oPFNRHxy9BOWmrsM4+1ihsnAoX5xf4IahZ1O3tLZt32hwcvA5bRFfIIZfExx39Ar8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHODc7pxO1g/KPfKN3H5oPvjHIKh9Ngb1GlhGSbxxmJ9IYFS2kv
	wYH2i7vJnGFko2mF722YYAg0PknJKRKYq8LGF5EkMLd4rD2ka6WZiZdbcQPh58pJ8A==
X-Gm-Gg: AZFdTZftiTlAumSPQACzAwATdOVSZHOd4sbieXYi9sHQZrzMv41zXb4xR+ocCoUhO+W
	tC7/IqVhS0/lcNpNL6xy26W03QrVvmC24Y01mOPj3UvS2w0PdU2F+Fcs2TxARsEH8g8+sYFNTiV
	GLgRLzr/0xwdok/TtRjlNIBlaPWvlrG7bwyy/+s2eC95uc0296Wo8PJVs1RsP0jbR0kxhALyt6T
	ucXqOA06WQJ/HCKH21aym3txl4lvQMjaW0TeDexoR/8x9oIBiYVYQlv+jZ7OaFHNGnmka1rdQ9y
	I0M8X+75jtoWv42lyDF0pFg/o1B5k6FYu30ZLYMDoisHkcMrA5B1B2zyD2tA2xtsIta5/tudo1/
	uUbg9oSBzGsfQ7JrxjdFbw/lvuctFegq6EKZmZ/M8613+xryKyE6ejDWs6bRVQJ4BAnec5frI24
	zViit06VLwdpBfMpznwQzH1/RlCrREZcO878LVtf1uaXEC8fWW9flT0j0aOyIJqjKA0WSl27y1z
	IBhptdo3Ul5AGiG527kKXLCQo0Jo+/XJY9AjpGsy+Wgk+D/D8gk2PlOHOAySUOY1RZQjSOv+ZXv
	cpClWd0WLn8mXAlsCoP82Oq2VrAF+fKZe5hILaizffLN2xoIojLU4Xvt2MMnKp+hQU0FMEovsAc
	yWjmRBfaFQmt25WMaC9eyWGEkT4XQ8dt7K6m2nqltaZqxxGHjOZ1WFpU8LqYMHw742dWWiBbFTd
	Mw7vQeiCU7yh8hr96RSAyJHiXB4L5jJoIBZEchUGKG87S2ADViZwbSTd97Bs163b7/wTNZxd4aP
	nWf13Uqfvee7m+iwGmCFQ2XvEwxy8vTSjAWOy5SH/ZYq81RxoxkxcZv0wzUN9iBhZ1bO6vu2nwm
	36slg5uU+n9ug67zfWYDiJb5KsF+wUR+pBxTp1pDb9dZNvccl7t5
X-Received: by 2002:a17:907:f496:b0:c52:4eb6:3a76 with SMTP id a640c23a62f3a-c59ea7f8751mr241297766b.24.1797977739045;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 0/6] wifi: mac80211: airtime estimate fixes, and the TID of 802.3 RX frames
Date: Tue, 22 Dec 2026 23:15:29 +0100
Message-ID: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141541_066520_73F0DFE0 
X-CRM114-Status: GOOD (  13.58  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patches 1 to 3 fix the airtime estimate that airtime fairness and AQL use:

- Patch 1: mt76x0, mt76x2 and mt7603 count the RX airtime of an A-MPDU
  longer than 4 ms modulo 4096 us, so the station gets more than its
  share of the airtime.
- Patch 2: a VO frame that mt76 or ath10k sends at an HT or later rate
  is charged at most half of its PHY overhead.
- Patch 3: on an MLD vif of an mt7996 or mt7925 card without 2.4 GHz,
  every frame is charged 4 us.

Patches 4 to 6 count frames received in 802.3 format on their TID in the
RX MSDU counters of the station. Until now all of them count on TID 0.
Patch 4 takes the TID from skb->priority, which mt76 already sets;
patches 5 and 6 set it in ath11k and ath12k.

The hosted Sashiko reviews of v1 and v2 found the bugs of patches 1 and
3, an LLM review (Claude) the one of patch 2. The one of patch 4 was
found reading the 802.3 receive path.

A KUnit test of the airtime and 802.3 RX code (not part of this series)
fails 9 of its 12 cases on wireless-next and passes all of them with the
series, in 3 runs each. It also passes, in one run, with the series on
top of "wifi: mac80211: unify frame queueing" v3, where the patches
apply as they are.

Changes in v5:
- Drop v4 patch 5, TSO and SG for encap offload. The hosted Sashiko
  review of v4 found bugs in it, and it has no user in this series.
  It belongs with the ath11k patches that use it, on top of "unify
  frame queueing".
- Drop v4 patch 3, which clamps the AQL estimate before narrowing it to
  16 bits. Without TSO no regular data frame has an estimate that long.
  It goes with the TSO patch.
- Rebased onto wireless-next 73726e7bf8e6.

v4: https://lore.kernel.org/all/20261219001911.4120896-1-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 ++++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 ++
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 +++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        |  4 +-
 net/mac80211/airtime.c                        | 56 +++++++++++++------
 net/mac80211/rx.c                             |  2 +
 11 files changed, 114 insertions(+), 19 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0


