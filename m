Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D6B606A686
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IzYbdRdk;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lw3rhaMK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=; b=IzYbdRdkU/r51T65hM0sq+O52k
	b8W8O3Vm50n30B+yhjFLlnsT9fxfD0Lsx2riObMY7pCmSNAITgadEecNYkYYWeqOEfpIMJ2Y9ZC3G
	iusABVTnVxRULdVGUmWAnpLQ6l/NAbUbtvQnGZuBU0DqHeeUYpx9U0UCtt8U6TUmuPH5DHDyqMqgH
	S9yHmuDv6ohjfuRaGp6cZWrwEN/2lM9cYqEqsZcUrMaegqvXrpi4Z/QHbvv5q3xTAfjQIAcOCtmaJ
	uVJjn/SJgo04pSGGVjz8PSki74tISC6r4UAyrqAcILHHhJki7uptQWUFu5Dkt121BIiC2zg8ZKDyH
	OaGjEzdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLY-00000003lL3-14U5;
	Sun, 06 Dec 2026 16:44:20 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLU-00000003lIt-2EO5
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:18 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so2489874a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575454; x=1797180254; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=lw3rhaMKuNRD+hXWOuHnnevni704SVMA3RTQwhTAdFa/TMVZXvM3fEiHejBpdxL3YZ
         twsDcSxzKSQcDhIAe4247JBiurTIdkhvkUSMIFldKqrk09VruZyjtkICSlApzBcnX3eU
         NEL41Wg/9fzWxy4nF1f7Pc91vIAHcERMJATEZeRtS4b/r7MZ/tU6iiySmSRCkqzCNGRI
         VRqzELkyh8dTXTIylrOPG3Sx5GgRcLYLeQTL3skBzX51iDfeXAMSAdEGkf3pF/mbCDW9
         mzIZeIfnRNmNpKl6fVPvdVpH1IoTnI/opkqjqbCrO9d7AH+SDt2piWsZBO/P0EaKJF9U
         xxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575454; x=1797180254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=AYDgPqasMahtQ4ANSpJqoxIgmQxR9iAi5+UrsLamxXfb7LMgIrRJkXVB/kLV9M1SPl
         I07RdbyVpBRsbo+faYT+Ozhqc8UWmfjM47R5lYWmwGshcg9fm0J3TghokaNvMlF3axGS
         OcW99xbTNsPlulJzPPry2BlwaaVofCJX30l1JaTHfOvkU5Ox79XfcIWvjsIUcjMFRyl1
         6ScyEMUiVXWZTEG24b9ca8STakdz7IkymTfh1AsBL1jlfH0xnYrdFLTzsQ1+5Cnw8z17
         +65wYoYFkx8JHY+FBtRaGqryUoUGSo8DyLBsJ4Aj57bdhX71N+WJwRj9NnMvi+x0R5u4
         JhXw==
X-Forwarded-Encrypted: i=1; AL+hErHng9xvBI7Lg11M0ZAjZttoa8FmtI0pMgZfz522ju8DTIvPan6QoNHdYxrQwf9Cb1KwXQMXvSI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFRONE23lNcLc4DNJ9lXtnDWC9RT2wWawcsvXHWglhKybqFI2SG
	ZVF5C3ZH4RyZK25BWYu1HUWqA/KUzGFq+3LcDMDY0yQ6RbZfT0uhpUXyDD3yc20JXw==
X-Gm-Gg: AZFdTZeq/47h5DdRcTB7chqXCIq41BbxLLR3ZhIZ5L7Dqp8J+X/r2RtegDUb58Id4fR
	W/7OnJn3Fc5+0GEGR+kv1Hqzk04e0PcbKVsMmK4JFXJxutJagEGHYZKdzfzJm/03JxTm2gES3AF
	PTNy54Kz+/u7cHJGWlrc1k9kI04YVB7oYdFIv8xIAtLAOpL81+BpC34PFtmuh3BKEk3/YRH+G7T
	FC0efNmVj0b6hTKnhluH8M3JdIwAHUVhDgy7qKu9D2XKH4+vPjWqf29D5STQipZAQauMckX4SHM
	m8eK+zszHIAcWyLv0CvOmiioUSz+8E1TCY3S97/PsJELJ+Qm1EljVC6w4LOnYyqj3BJ/MLh52WQ
	M7WEjLRgWnnFpQRKOqzWq1eHWtSiZBYRiV5rFUBICsDYHG5padoJRYQCX2JPYD5OqkmoWhu6ORg
	1u/5B2tp4CVZPXVjSo/JaNnuIm4VxGdUNZ60DTA3ATfFsI8TfgkKRCOS2+Wc2S84OhJKO03YEaN
	AYNV/AI+7J0JCq+BxaA5mPRE1clAWv/jcDoFR5iClPODqQXf+ebovn5OgVGqI2Gb8H+27yMsk2j
	rnJlkOuZ0LY6P9gkKOyfJ3mjLbugbaVabycONr5voji5t8Pwn7IbZEGhIimjGP0LHiQL9CR3ZTk
	dRrDL5KKqa2zQCf+kmHXG2N7oHPrcZbVMr5q06ULZJzR1gMPYVOmKnQTwC8oQIwT2+NkQtOBho+
	kE+EksfcmSJBPbAwn+jyy3YGwR/Go5GQrUG8eAUWFSXQkIS0360biLE+tKIR9RqfaFlNuCI4dzb
	qhgPfmwSWtYs0B8x9/CgbA/85PRR0nozDI+Zsh04KRV4L3VqYk4DBsTZ0SFG/ejGnLHMyAhMvER
	1mGr0dEESOWJK74hWYx19/nYt54gTRn1p1lDjr1SCbg=
X-Received: by 2002:aa7:d7ca:0:b0:6bd:2ed4:d0e6 with SMTP id 4fb4d7f45d1cf-6bd2ed4d290mr132572a12.39.1796575454385;
        Sun, 06 Dec 2026 08:44:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:13 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 00/14] wifi: ath11k, ath12k: RX fixes
Date: Sun,  6 Dec 2026 17:43:58 +0100
Message-ID: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084416_612757_CEF3B557 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RX fixes for ath11k and ath12k. "The hardware" below is an IPQ8074
hw2.0 with firmware WLAN.HK.2.12-01460. All of them were found by an
LLM review (Claude) of the code; 3/14 was then reproduced, and the
result for 1/14 below was measured on the hardware.

1/14, 2/14: the RX checksum is trusted for frames the hardware did not
check (ICMP and ICMPv6, IP fragments, 802.11 fragments). For 1/14, on
the hardware with OpenWrt's ath11k, 50 frames per case: with ath-next's
rule the AP answered 50 of 50 ICMP echo requests and 50 of 50
fragmented UDP datagrams with a wrong checksum; with this series it
answered none and counted 50 checksum errors each.

3/14: with frame_mode=2 (Ethernet decap), a station that turns on
4-address mode on its own side gets data frames with any source address
delivered. An ath10k station sent 200 broadcasts with a forged source,
and all 200 reached the AP's bridge, which learned the forged address
on the Wi-Fi port.

4/14 to 6/14: both drivers keep one receive status for all MSDUs of a
REO reap. A group-addressed MSDU behind a decrypted unicast one skips
mac80211's replay check (4/14, 5/14), and ath12k sends EAPOL and
decrypted group frames after an Ethernet-decapped frame down the 802.3
path (6/14). On the hardware the firmware releases group-addressed
MSDUs through the REO error path, so 4/14 is not reachable there.

7/14 to 14/14 are new in this version, all for ath11k:
- 7/14, 9/14: RX buffers leaked when a reap ends inside an MSDU, and
  when an MSDU's length ends before its last buffer.
- 8/14, 11/14: a pdev id and error codes from the hardware used as
  array indexes without a bound check.
- 10/14: a reinjected fragment buffer is mapped DMA_TO_DEVICE and
  unmapped DMA_FROM_DEVICE.
- 12/14: the peer address read after the lock is dropped, for a debug
  message.
- 13/14: a raw MPDU that comes in several MSDUs is decapped as if it
  were one.
- 14/14: the monitor reap timer is armed without being set up on
  IPQ8074, IPQ6018, QCN9074 and IPQ5018.
8/14, 9/14, 11/14 and 13/14 act on values the firmware or the hardware
supplies; no released firmware is known to deliver the input that
triggers them.

I used Claude (Anthropic) to help write these patches.

Changes in v4:
- 7/14 to 14/14: new (a v3 was not sent).
- 1/14 to 6/14: unchanged; rebased onto ath-next.
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (14):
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
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs
  wifi: ath11k: set up the monitor reap timer on every target

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 335 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 9 files changed, 318 insertions(+), 96 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0


