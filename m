Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBEB606A6B3
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OYuI0I6o;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gXvhsMH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=; b=OYuI0I6oju1vJsm1jysPZ84gjv
	knK5fJuT06IrY5sol33U9spw5R8y2i4aWH9ATW4xIDLQ5RCIIZ0UuKjmYPpNKbT4kefJrY/7Qtdus
	ZIRzHGGm4rMAhu/JKvBMQujYoKR15yFCz3TQBsME44mkCX0dy35vtEb15fPex+QJ5qWXaUp/Y3KcD
	flYJIz/JK38u6WaBcU4lPs9DVMlMB5on3WafZW9lEU4bnwm0CbmT0iUIFhXcOv3XiiEzZwb/QmPR0
	JpAhbJLNPRlAQRabc9NxSFVHTrxx6ED5Af0ouEWQFrJLVuAgzavsfN4MlzsnuevWVSNNwbSM/2PA5
	hSU18n3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb5-0000000Bzva-2tfW;
	Wed, 23 Dec 2026 03:00:59 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb2-0000000Bzu6-0sG0
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:00:58 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c59f95a796eso77395266b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994854; x=1798599654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=gXvhsMH7PzvUgIkDjnaojGHrUSFtZHTZcVZsGc4NAaRNS8L3e3BEeNFrQfzEsFv4hp
         XXw7ryYrHbEeSTvtwnzQaWASnmiglbS/6PY11ZuacCASfRukHefvgv/m0a+qyXHedTtO
         3WZWpnpMdkSA19ZH8MxkWEyPgqNQnfHxbtvf+23QoiKEZRnlatoHtP1rQtf0dB7FydoA
         Ozf72cO1echWTP9cFyKEA0va6X+PsYMOLmq8/3YYssZeltm8l8TBgjaS1yJ6ztK856ps
         35JDx2XGlBl8CqL5SHQjHfBDSAMBtBrJ6+yNYKfwdBriyA3SMd2aJ40AmY6E2ph1HCUu
         k/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994854; x=1798599654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=uSJyXkD0Sa6KBGfsd1oL8XhxJ+0Qn3UD35/pF92ytOhHOzYn6sOI1h0ZZye7exF2UJ
         0hGsBpsBBmPoM0GStoT0ZxtVDnZ3gXa2TLsWuUkM7htGryyqMsNZhGrsnfPTaw33Hlj6
         +WWsrso/I2KfnWOVveEbc3aAXhrRmvGhtQH3uHgsuXbRVntQs1eETOvgjRLN9Ygg3YsX
         GtE2QCFyHTbTQCQ9Jrm6/GqdKbog7meslFXoY5+ZLNROrkMujgD0D78Qb2fa8HcBGIVi
         d1thzi+LUQiqmCFcBBVqGyldg0vXns7NDtytOl6WuXXkyz9cECiH0zKGHRXfeiy0rida
         6yLQ==
X-Forwarded-Encrypted: i=1; AL+hErGhD0M/WhZ342ph2MMehJIK11ZOv0cAkLXKmqSCl3qySta7zBzfwMJl7TQkpJXwJhY+rZaJq6k=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqXTfSEds5ppxyIcGAKYkbfEmgYIuoStNBgxJTx13Gy/3Ht7kQ
	LfRL4hod2YxB/NAvHRjiikGduM33WyzoqxIERbk20LgRJ4lKjYOmofzZzE4ts4nagQ==
X-Gm-Gg: AZFdTZf+dAyuMDpviasqU6IAQyDsbViMAnZV8TuAu9ew/YFcqjE/aDr2LIH/zWU5xUe
	oXaNMkiSwYk0OR+pjLlhFkTFkAbflJpfGzTv9MMqMeqHvjR9Wm9BiA5gzzar3Fvwefw58R+mDLx
	3yJoMz3Zg6OHmB9Csloe3GspQLpr1ZiEXUhYR6Xwo0BC56SjNVNmBrDkFGM0xVcvvsp2l5E58yB
	mcv0Td8UecxEgttyZRya0PZBXMZffolKnRwF9KrXIIznCvpCf2dmc+a4s80LFiWsnsw4b7RsSMJ
	GlCIO3i8hbyFO3dTkP0SQ8kFbwJDkbBvzy0FHPAicLVy3AkZdTbM6t+viCcqBpcYvljtY3I1kd/
	q+0Y5ZPbRTsmJvsJPympGm1lztMzTHMJVjKSAOV0axBl10TP5/HZYaTAXTtmfVphRUXU4kVe0cH
	8z0vLKrhaLjfQvtG3CLqrcYDV9twjL57B5Nfp0flVcNL+5P4lAVd7o5YXWLl18lGwXy8iVrrqUR
	As+U2ByYObRlB+IPtddD/BFQbkb+3tvs1YP+fB5UmiNCsEdpZ6s/61yfIHCRyvUE2nkxUlOwyGU
	+SMmTV4uKjHb6ft7Cf0q3cK3UyggdJ3ka4WjK1lPicjCdytuXXd0Bgf9sIB+HqSG3x8S+O/bKju
	t/N/e6ANXNZtFq4ikRpXJHfdaad2lUMzw7Y9FdfcGCI8G4s72qDoHasTuAF/hykSRamk8oXBjEv
	Rg2dSu/hBa+hI7Y2abLc9VRYnReHFDuFCbh9j8WvquBwFbG7ebjiI+8NGOtFdUrmOGo5GadKylH
	fg7c+LfrkMD+VhLwrcaVI9h5Qg761fPp0ge5BA7ihGmCj4kfw7ZNYEyxjEdFSexhmJa/sNCHNP5
	03UTRg30+H8O3W6uLpvfcTIbXoPkbXpuvQ==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c59ea80262fmr298826066b.13.1797994853683;
        Tue, 22 Dec 2026 19:00:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:52 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k, ath12k: RX fixes
Date: Wed, 23 Dec 2026 04:00:34 +0100
Message-ID: <cover.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190056_307998_5DC4FE22 
X-CRM114-Status: GOOD (  11.93  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RX fixes for ath11k and ath12k. I found them in a code review with an LLM
(Claude).

1/15 and 2/15: the drivers took a frame with a wrong checksum as good when
the hardware does not look at that checksum. An IPQ8074 access point
answered 50 of 50 ICMP echo requests and 50 of 50 fragmented UDP datagrams
with a wrong checksum, and none with 1/15.

3/15: with frame_mode=2 a station can send under any source address. An
ath10k station in 4-address mode sent 200 broadcasts with a forged
source, and all 200 reached the bridge of the IPQ8074 access point. With
3/15, 0 of 32 did.

4/15 to 6/15: flags of one MSDU stayed set for the next one of the same
reap.

7/15 to 9/15: RX buffers and link descriptors leaked. 8/15 and 9/15 need
a fragment behind an entry with an error, or one that is received during
a CAC.

10/15 to 15/15: missing checks of what the descriptors say (10/15, 11/15,
13/15, 15/15), a wrong DMA direction, and a debug message that reads a
freed peer. I know of no firmware that delivers the descriptors the four
checks are for.

I tested 3/15 and 8/15 to 10/15 with KUnit tests around the driver's own
dp_rx.c, in QEMU with KASAN and lockdep. The cases for these bugs fail on
v4 and pass on v5.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- 3/15: v4 also dropped the 4-address frames from which hostapd learns
  that a station wants WDS, and such a station could stay without its
  interface. They go to mac80211 now.
- 3/15: compare the address after base_lock is dropped, and access
  use_4addr_set with READ_ONCE() and WRITE_ONCE() (Sashiko).
- 8/15, 9/15: new. 10/15 returns the link descriptor too (Sashiko).
- 13/15: corrected the message, 14/15: corrected the Fixes tag (Sashiko).
- v4 14/14 (monitor reap timer) is gone, Gaole Zhang has posted a fix:
  https://lore.kernel.org/r/20261216093803.696747-1-gaole.zhang@oss.qualcomm.com
- Shorter commit messages, rebased.
- v4: https://lore.kernel.org/r/20261206164412.2654357-1-julius@bairaktaris.de
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: decide for each REO exception entry whether it is
    dropped
  wifi: ath11k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs

 drivers/net/wireless/ath/ath11k/core.h        |   2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 367 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c       |   2 +-
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath11k/mac.c         |   2 +-
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  10 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 12 files changed, 333 insertions(+), 112 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


