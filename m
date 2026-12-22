Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56448606A686
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q57DsH+c;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ze4oll0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=; b=q57DsH+cZGqFGHa2mo0fXCYOtk
	oTqHXntMBMOPnotAE5DZe8iH4wo2BOl9vTNLrZUFXHQ0ulg9zn0sRrin1HMMLC8lKDznb76Q7PnhH
	qiI72dIfRLEu5gcXHyZI/Zlq7UcfCPVLNsJ9Zbucx1ZS69rUESDioomh6coxVm33NdWOPJXMWggET
	x0rMOyWXIkCteU7SbcVtnH+bEuL8LnQHKuQD5mjsKZc7cYgpoAmS2vdxF/9cTCjFqt1tUdEOYcpSh
	GiiPE/YC2BD7LHJEIGWtlH6s+asy8Un5pNedSPHvd+7lYWi+CGgsx+W3Sw8wxewfDzsGQnB24T+4g
	33VpcAvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p4-0000000BefF-0PLO;
	Tue, 22 Dec 2026 21:55:06 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p0-0000000BeeP-2UaP
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:03 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1353897a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976500; x=1798581300; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=ze4oll0aWBFKs2r8KecA+9H8jH+weTFP/H6VcRGoNxlXg04LWBvNTvm4XoG9QVUUjA
         OQdxqE4SDbVDeyENUVVKh5HFn5me0ZVmDZ8SrMiKgXoYiFy9aLQ0srv9yA1LZtUZNItD
         46UgyODRmMWjD87Q+JALli3SMnwmfgZkA1mZhL5QNiOKJ5gcTIOZBorP5DBAoNkofOOp
         tPsCqn4J0qLaUhOhPsWYQLIbDAbBUkgwQgL13mJhVdmJtpBdFWKbXMehVV/BWj/J+OM8
         R1NmGwCYxkkBYSFeiZvp9qHqu+i3GDWvouvf61O48Kv/H8BLeD70MaCEPgupi2hPWwug
         MrNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976500; x=1798581300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=qAiyvg4i8crOCEi0pavadWpu5HlQxeTfFzjgDLRvIEw0lwFjg2RVxiChWWOA77wF1p
         2m09kCYdJwjRKprJA6PEvhHs7TJueTM/08u3YnBYi6BEIEOXt1UpCIZpYUQHVPilFEGt
         TQfyFa7qRlDKr/Vd8gosKBb6anA02veBMEZXxz9ttBW16FrHksU0PaK2206t+p2FcLMO
         sD9+ZEV6yqm+VNPj/0XiwfxHP85ONBY2lVGaG71KE6s+Ctq0XYN9vlAc4nfUvILGshw5
         aHV5CjwcKOY5iXUEyxiBZNcMf430GlysSTsWlkyfF5P0o7zjqiO/f2hPYn+QxB39IMvR
         77gw==
X-Gm-Message-State: AB4q+uEpV8UjXpiOPHgjTQgRShfWUDQ4tKf2nlox1S8ceKVVsncLlruc
	8HRWtSE4ZjolJDeyP/ninutPzfRgpip6fcdPtU2IJterK45V8UrrhSltG48lpw/Hig==
X-Gm-Gg: AZFdTZfHYmEy77NEEPvPQPFz+v30x/8DuiIkxBf/Gfpz1/HqGODxzzk8LdwV2RyOix9
	SflA58aRMNJChoso5MmtrER7cUI4cRgY2ydBQn4FBfa3/nCzE5PzaxY0FtGQg6UJrkgnhXRxNVT
	VoykfgJB78KzqhQeP0STFvBhxcDzKrgL4G0TLhgo0BxoOEINYM7AxsxJwRPX7brz8hwwJc0+q30
	OKCV5nco321fJlZ5EkE5pSuoCEyubf1PvSfdi6VtM/BHsVXnTlAMr4S5nHfRp5VDNNtz1+l9soM
	6mAw9qpXVjj1hsntNBeChEPdmv8v2oPVHRS0Df1SJY6jFme8uNILOrIBH9WKVsiVNqptpaMHHTO
	tBlhxzz0prSaWF3FacaYXn7LrK7TTrjazb18CmrWE8BY8k1kYE4oOSuTlJBwcCxqh8hdtBjzleM
	3bWLahVoMmBlK84O7ZQNYJ2G38EihNmSnypyCu1TMDPZI9geTAjafJLhXcJiGQUgdUtkgUxJrv5
	5vu4TREVrTrk5u8J4rNr427Fp9nuy/TDv6kHE7vPouXMQg+TlYS/YY1WqmYGl6txBfuoebLUUQE
	P6odJq9V7m4YY6QB7b/Ippld+VnrMHY5KeKa0bEF/CQs94vFfA63Ja1ZYsD3zEJ4xsX2xOuVbke
	YGgvupAmgIlY2MfOW+B71hp0trBEcjXJbcoqMXTIQYvxtMsxG94Lk07/G3nho1tHwaP9Qr1qmq/
	18OAJtDGqQ7BAbCmJI0XYTpfiySUYTQK3sEXJymTh2gkZnobZgFAb7P8f7OijN+/Lhq5pXxhcCW
	ogpxuJ6by5p54On2MOf1/BgIo0CMVgK6C0LvZntWkjts5e1bI03lkmwTtkhOLkcmLVEzB1K7Z1M
	HcYKlWaDHpoEDXtWNmm9m6Qb9lsLp1w=
X-Received: by 2002:a05:6402:234f:b0:6c0:88dc:ff72 with SMTP id 4fb4d7f45d1cf-6d2fff8efc1mr2252029a12.26.1797976500582;
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k: firmware crash recovery fixes
Date: Tue, 22 Dec 2026 22:54:42 +0100
Message-ID: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135502_675734_E5855F71 
X-CRM114-Status: GOOD (  14.97  )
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

Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
WMI sender (1/15), frees radios and ring memory still in use when it
fails (2/15, 3/15), sends on rings it has not rebuilt yet (4/15), and
lets cfg80211 commands crash the restarting firmware again (5/15).

6/15 to 8/15 are Florian Maurer's AHB recovery fixes [1]. 9/15 to 11/15
fix error and teardown paths of the QMI service and the AHB probe that
12/15 relies on. 12/15 stops the restart work of an earlier crash before
remoteproc takes WCSS down: a crash while that work sets up the rings
ends in an asynchronous SError. 13/15 keeps the thermal cooling devices
across a recovery, and 14/15 sends the throttle state to the restarted
firmware. 15/15 does for ath11k_core_reset(), which PCI devices use to
recover, what 12/15 does for AHB. 14/15 and 15/15 are new and were found
by an LLM review (Claude) of the code.

Tested on a Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with both radios as APs:

- 1/15 to 13/15 on OpenWrt's 6.18 kernel: nine runs, eight of them with
  a second crash at a growing delay after the first. The router kept
  running, both radios came back and the firmware took the next
  simulate_fw_crash command each time. When the second crash came during
  ieee80211_reconfig(), mac80211 warned once in
  ieee80211_reconfig_stations().
- 14/15 on OpenWrt's 7.3 kernel: a cooling state of 80 takes TCP to a
  5 GHz client from 95 to 32 Mbit/s. To a client connected after a
  firmware crash it is 95 Mbit/s without the patch, although cur_state
  still reads 80, and 32 Mbit/s with it. A state set while the radio is
  down gives the same two results. One run each.
- 15/15 on the same kernel, with the reset fixes [2]: ten debugfs
  hw-restarts during the recovery from a firmware crash, eight of them
  74 to 216 ms after the new firmware was up and two within 10 ms after
  the first radio had recovered. Both radios came back each time. In the
  last two mac80211 warned in ieee80211_parse_p2p_noa(), as it does
  without 15/15. On this device the SSR notifier of 12/15 already makes
  the calls that 15/15 adds.

I used Claude (Anthropic) to help write these patches.

Changes in v5 (v4 was not posted):
- 14/15, 15/15: new.
- 1/15 to 13/15: code unchanged, rebased onto ath-next 6c17058df513.
- 6/15: the sentence on the pcic change is dropped from the message, as
  agreed with Florian.
- Christopher Griffin's Tested-by added to 1/15 to 6/15 and 8/15 to
  13/15.
- v3: https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/cover.1793531790.git.fmaurer@disroot.org
[2] https://lore.kernel.org/r/20261219055956.3803827-1-julius@bairaktaris.de


Florian Maurer (3):
  wifi: ath11k: don't disable ext IRQs twice
  wifi: ath11k: depend on RPMSG instead of selecting it
  wifi: ath11k: ahb: stop TX before WCSS is reset on a firmware crash

Julius Bairaktaris (12):
  wifi: ath11k: initialise the CE descriptor waitqueue once per device
  wifi: ath11k: keep the radios when a firmware recovery fails
  wifi: ath11k: keep the srng allocations when a firmware recovery fails
  wifi: ath11k: clear CRASH_FLUSH only after recovery rebuilds the rings
  wifi: ath11k: hold back WMI commands while the firmware restarts
  wifi: ath11k: release the QMI handle when the QMI service init fails
  wifi: ath11k: ahb: configure the IRQs before the firmware is booted
  wifi: ath11k: free the queued QMI events when the QMI service is torn
    down
  wifi: ath11k: stop the restart work before WCSS goes down
  wifi: ath11k: keep the cooling device across a firmware recovery
  wifi: ath11k: send the throttle state when a radio starts
  wifi: ath11k: stop the work of the old firmware before a reset

 drivers/net/wireless/ath/ath11k/Kconfig   |   3 +-
 drivers/net/wireless/ath/ath11k/ahb.c     | 135 +++++++-
 drivers/net/wireless/ath/ath11k/ahb.h     |   4 +
 drivers/net/wireless/ath/ath11k/ce.c      |  16 +-
 drivers/net/wireless/ath/ath11k/core.c    | 123 ++++++-
 drivers/net/wireless/ath/ath11k/core.h    |   5 +
 drivers/net/wireless/ath/ath11k/dp_tx.c   |  11 +-
 drivers/net/wireless/ath/ath11k/htc.c     |  22 +-
 drivers/net/wireless/ath/ath11k/hw.h      |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |   5 +
 drivers/net/wireless/ath/ath11k/pcic.c    |   4 +-
 drivers/net/wireless/ath/ath11k/qmi.c     | 391 ++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/qmi.h     |  38 ++-
 drivers/net/wireless/ath/ath11k/thermal.c |   4 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |  44 ++-
 15 files changed, 689 insertions(+), 117 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


