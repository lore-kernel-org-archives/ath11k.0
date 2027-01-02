Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97ACE606A31F
	for <ath11k@archiver.kernel.org>; Sat,  2 Jan 2027 17:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UTfHIitw;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TBfRrFFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k78Il5KdSGZ72iWUVdYBLhHcK2BH2/9AItx0BwQigtI=; b=UTfHIitwleaxpe4sp9aOFdXMYO
	O4Uy6TbK76JCkUcB61dcnG4OBPrwaibHUw1ecXE6b3FisX3HKmDk/Q+aFw7Oy7JiHsVRDyngowsnf
	+fM7q8eNE3ymAFgXlZ6lQZpdW72boE3p4nqH+eiXg+31/VgNTKlbfMK1zl4hDrDLWKWeCBi43dZNL
	ncebqOaMHE5vxHrBP2MRBbdm/W/KmCz5P3tVzfrmaAO/Y1+7c+xlceEtXKvHPgFFJr83f70t6G5F3
	0BJlRcXYOkeaLJzetSQPSwFNWkiB6X4RGW+4Cb7hepd+5Wq96aviXygd0KA960M9jSbuA494oKE8H
	ODvDSfoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk32c-00000002kqR-4A9R;
	Sat, 02 Jan 2027 17:37:18 +0000
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net ([162.243.161.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk32Y-00000002kps-01u5
	for ath11k@lists.infradead.org;
	Sat, 02 Jan 2027 17:37:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=k78Il5KdSGZ72iWUVdYBLhHcK2BH2/9AIt
	x0BwQigtI=; b=TBfRrFFQcftAQctvoIunJDEm/0wnnQNj4xaXDOMc0BF9g5wQMc
	rmr6aRA0XhC/aUYB+dOxGWrq5I6yb5Mq70fCwm4GIUkNV0G4bDwKW9I/CNGh7Sgc
	9eqF7jkDSul8N26Vtkegm6heVwhanqxncvsZZqRv1/3Z9+55/3L6CUiIk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQCndjrBNTlrmwlXAA--.60064S2;
	Sun, 03 Jan 2027 01:37:05 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Manikanta Pubbisetty <manikanta.pubbisetty@oss.qualcomm.com>,
	Karthikeyan Kathirvel <karthikeyan.kathirvel@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] wifi: ath11k: base_lock and data_lock deadlock on fragmented TKIP Michael MIC failure
Date: Sun,  3 Jan 2027 01:37:00 +0800
Message-ID: <20270102173700.1945-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ywQGZQCndjrBNTlrmwlXAA--.60064S2
X-Coremail-Antispam: 1UD129KBjvJXoW3WF17WF13Kr1fCr43tFy7Jrb_yoW3GFy3pF
	y3XwnxKa4xZFy7XrsrtF48ZF4UZwsxCw4j9r4Ygry8ZF1jyFnYqF43JFn7ZryjyrWUGw1f
	tw4jqrnxG34DurJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUyCtCDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgYACWs4JjCPigAAsN
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_093714_191413_00C9FB5E 
X-CRM114-Status: GOOD (  10.28  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA BH
spinlock deadlock in drivers/net/wireless/ath/ath11k/dp_rx.c (inspected
on mainline commit ec4bfec84a86 and ath.git ath-next), which we
confirmed by code inspection and reproduced in a 5-vCPU SMP QEMU kernel
via the top-level ath11k_dp_process_rx_err() and
ath11k_dp_htt_htc_t2h_msg_handler() entry points. Because moving TKIP
MIC error delivery outside ab->base_lock interacts with in-flight
ath-next patches touching ath11k_dp_rx_h_verify_tkip_mic() and
ath11k_dp_rx_h_defrag(), and we do not have physical ath11k hardware to
test a fix on, we are reporting the issue first for your guidance.

Root Cause & Locking Cycle
--------------------------
Since commits 243874c64c81 ("ath11k: handle RX fragments") and
e44de90453bb ("wifi: ath11k: Fix race condition with struct
htt_ppdu_stats_info"):

1. ath11k_dp_htt_htc_t2h_msg_handler() -> ath11k_htt_pull_ppdu_stats()
   acquires spin_lock_bh(&ar->data_lock) and calls
   ath11k_dp_htt_get_ppdu_desc(). When
   ar->ppdu_stat_list_depth > HTT_PPDU_DESC_MAX_DEPTH, it evicts the
   oldest htt_ppdu_stats_info entry and calls
   ath11k_htt_update_ppdu_stats() -> ath11k_update_per_peer_tx_stats(),
   which acquires spin_lock_bh(&ab->base_lock).

2. In the reverse order, ath11k_dp_process_rx_err() ->
   ath11k_dp_process_rx_err_buf() -> ath11k_dp_rx_frag_h_mpdu() holds
   spin_lock_bh(&ab->base_lock) across ath11k_dp_rx_h_defrag() ->
   ath11k_dp_rx_h_verify_tkip_mic(). When Michael MIC verification
   fails (mic_fail:), it calls ath11k_dp_rx_h_ppdu(),
   ath11k_dp_rx_h_undecap(), and ieee80211_rx() while ab->base_lock is
   still held. When ath11k_dp_rx_h_msdu_start_freq() (reading
   msdu_start.phy_meta_data) yields neither a 6 GHz center frequency in
   ATH11K_MIN_6G_FREQ..ATH11K_MAX_6G_FREQ nor a 2.4/5 GHz channel in
   1..14 or 36..177, ath11k_dp_rx_h_ppdu() takes its else fallback
   branch and acquires spin_lock_bh(&ar->data_lock):

  CPU A (REO exception-ring RX fragment defragmentation):
    ath11k_dp_process_rx_err()
    -> ath11k_dp_process_rx_err_buf()
      -> ath11k_dp_rx_frag_h_mpdu()
        -> spin_lock_bh(&ab->base_lock)
        -> ath11k_dp_rx_h_defrag()
          -> ath11k_dp_rx_h_verify_tkip_mic() [mic_fail]
            -> ath11k_dp_rx_h_ppdu()
              -> spin_lock_bh(&ar->data_lock) [spins]

  CPU B (HTT PPDU stats T2H indication):
    ath11k_dp_htt_htc_t2h_msg_handler()
    -> ath11k_htt_pull_ppdu_stats()
      -> spin_lock_bh(&ar->data_lock)
      -> ath11k_dp_htt_get_ppdu_desc()
        -> ath11k_htt_update_ppdu_stats()
          -> ath11k_update_per_peer_tx_stats()
            -> spin_lock_bh(&ab->base_lock) [spins]

Commit de06b2f75190 ("ath11k: fill channel info from rx channel")
introduced a fallback for invalid channel metadata. Commit 3597010630d0
("ath11k: fix crash caused by NULL rx_channel") describes a crash on
the WBM error path during connect/disconnect testing on QCA6390 hw2.0
PCI. Neither commit establishes that firmware supplies such metadata
on the REO exception path in this report. Whether the full sequence
occurs on physical hardware remains unverified.

Controlled QEMU Reproduction
----------------------------
We built an unmodified mainline kernel at ec4bfec84a86 and booted
it with a test initramfs on a QEMU Standard PC (i440FX + PIIX,
SeaBIOS 1.13.0-1ubuntu1.1, five virtual CPUs). The guest reported:

  Linux (none) 7.4.0+ #12 SMP PREEMPT_DYNAMIC Sat Jan  2 12:57:40 CST 2027 x86_64 GNU/Linux

We have one recorded run showing the hang. The total number of
attempts is unknown, so we cannot estimate a reproduction rate.

With CONFIG_PROVE_LOCKING=y, CONFIG_SOFTLOCKUP_DETECTOR=y,
CONFIG_MAGIC_SYSRQ=y and watchdog_thresh=1, an out-of-tree test module
populated in-memory LMAC SRNG rings (reo_except_ring and
wbm_desc_rel_ring, using ipq8074_ops) with two fragments of a TKIP MSDU
carrying a mismatched Michael MIC and zeroed msdu_start.phy_meta_data.
It filled ar->ppdu_stats_info naturally to depth 17
(> HTT_PPDU_DESC_MAX_DEPTH) by feeding 18
HTT_T2H_MSG_TYPE_PPDU_STATS_IND skbs (with HTT_PPDU_STATS_TAG_USR_RATE
TLV) through ath11k_dp_htt_htc_t2h_msg_handler(), then used a one-shot
180 ms kprobe delay at ath11k_dp_rx_h_defrag() to align the race window
between CPU 1 entering ath11k_dp_process_rx_err() and CPU 3 entering
ath11k_dp_htt_htc_t2h_msg_handler() (ppdu_id=19), without acquiring any
ath11k locks in the test module itself.

The same run produced all three observations below.

1. Lockdep reported the circular locking dependency between
   &ab->base_lock (ath11k_dp_process_rx_err+0x9a7/0xd20) and
   &ar->data_lock (ath11k_dp_rx_h_ppdu+0x27f/0x2c0), with the reverse
   edge in ath11k_dp_htt_htc_t2h_msg_handler+0x60c/0xec0.

2. A sysrq-l all-CPU NMI backtrace at 1500 ms simultaneously captured
   both CPUs spinning in queued_spin_lock_slowpath+0x6c/0x300:
   - CPU 1 (p03_rx_err): queued_spin_lock_slowpath <- do_raw_spin_lock
     <- _raw_spin_lock_bh <- ath11k_dp_rx_h_ppdu <- ath11k_dp_rx_h_defrag
     <- ath11k_dp_process_rx_err (waiting on &ar->data_lock)
   - CPU 3 (p03_htt_t2h): queued_spin_lock_slowpath <- do_raw_spin_lock
     <- _raw_spin_lock_bh <- ath11k_dp_htt_htc_t2h_msg_handler (waiting
     on &ab->base_lock)

3. The soft lockup watchdog subsequently reported both CPUs remaining
   stuck on those exact stacks:
     watchdog: BUG: soft lockup - CPU#1 stuck for 4s! [p03_rx_err:120]
     watchdog: BUG: soft lockup - CPU#3 stuck for 5s! [p03_htt_t2h:119]
   (followed by 7s and 8s reports before guest poweroff).

Note that msdu_start.phy_meta_data == 0, the in-memory SRNG descriptors,
and the 180 ms kprobe delay were synthesized/injected by the test
module, and no physical ath11k hardware or firmware was tested by us.

Design Questions & In-Flight Patch Notes
----------------------------------------
1. Should fragmented TKIP MIC failure delivery (ath11k_dp_rx_h_ppdu(),
   ath11k_dp_rx_h_undecap(), and ieee80211_rx()) be moved outside
   ab->base_lock in ath11k_dp_rx_frag_h_mpdu(), matching the handling
   outside ab->base_lock in ath11k_dp_rx_process_msdu() /
   ath11k_dp_rx_h_tkip_mic_err() and ath11k_dp_rx_deliver_msdu()? This
   also avoids calling ieee80211_rx() while holding ab->base_lock
   regardless of firmware phy_meta_data behavior on REO exception-ring
   fragments.

2. Notes on in-flight work touching the same path:
   - "[PATCH ath-next 2/2] wifi: ath11k: drop TKIP frames too short for
     the Michael MIC" (Message-ID:
     <20261111080620.244164-3-julius@bairaktaris.de>) frees msdu and
     returns -EINVAL inside ath11k_dp_rx_h_verify_tkip_mic() for frames
     shorter than head_len + tail_len. If MIC failure delivery is
     deferred until after releasing ab->base_lock, malformed-frame drops
     and genuine MIC mismatches will need distinct return handling so a
     freed fragment skb is not passed to delivery.
   - "[PATCH RESEND 1/2] wifi: ath11k: Fix the tailroom check when
     reassembling RX fragments" (Message-ID:
     <20270101-ath-defrag-tailroom-v1-1-b3a4af0e74bb@gmail.com>) also
     modifies ath11k_dp_rx_h_defrag().

We are happy to prepare a patch against ath-next once you confirm the
preferred direction and merge order.

Best regards,
Pei Wang


