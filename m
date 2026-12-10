Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED77606A31A
	for <ath11k@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Cd/BlRc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0mlfHWy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DsoS7wey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lJlxhE2HuhVsdjlQRyqtcwhFAUZVFvew/KlFJBGG2nY=; b=4Cd/BlRcfHK1OK
	2coLuWUhUnCorH3LldF3PesqfebMACSCmIT0+CK5LVM6wdSdQ3xldZMMTOL6yuBaZuRCoDGUjbTm9
	RW7/daJtVfAjF11v5HVH3pKOBkx/ylEgEIo1LaVi2/hwLRvRHfcuhe79RQmd6giJ6GCjh+Wiw5pFj
	aeNiOISSLbBdyslAcfdVGFTrRX9Z6lQ/XkZkJtcdq1hbXHrFCJn7IEL9yK1T2vId2nrIXjzgzfFI7
	53YISTYItTBXtxLjzJMXT08Ax+7++w+6qtRdrPv0LxQJwm3/arRTLLCgo2oZJAoNKjSqy53FiW/tA
	DzjWXpjV6xddZDXlwI1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTaE-0000000Dfi7-1k7u;
	Thu, 10 Dec 2026 02:08:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTaB-0000000DffF-3GhQ
	for ath11k@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:33 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LDr031114471
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lJlxhE2HuhVsdjlQRyqtcwhFAUZVFvew/KlFJBGG2nY=; b=E0mlfHWyrI+pVCBt
	729ZdwxreliZDNTjf0boKVv/sCx7/NwpWSj1i/RBhgWKRu3MCHIVXu0MTwx9I370
	FDgiUXqFXcPG3x8UTNFpAyX1eZIj6o0GmnXgPe83J/1CVuWVYlQhAtt8otvvwojo
	bkxqJSGb9noWAFNQ3uz5jfCGLSN6nD0WLMKcH0RTdfn0e7mcugI6aL90h42i3nHU
	80bAlKFq0I9nmunh2d5YY3S54KAi7tEqG/25G7bXhB/8X3dsWSVRDt0tnqCXnNK/
	qKDoaat8Gw4NqfdYexf4X8P2Rx67aRNkZ/xksm3oHfJsT9GbnRt4j8jDyFTqLrUo
	lUTHCA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrappu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:31 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so153986b3a.1
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 18:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868511; x=1797473311; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJlxhE2HuhVsdjlQRyqtcwhFAUZVFvew/KlFJBGG2nY=;
        b=DsoS7weyvNBMawedC13i1G8Yd5YfCDls8Ic2AFV87kS2didad8V3TlZT7N2bpfiigo
         v+1SnRYvavqJ6hz2xe9BM8kLGbC6S7F0re3tRXHZncPqkbLBar5Dn7ZvJpwF4Ct6XCJT
         aPV5JDCFtfpb0TMtXJLNLw1Sg0UP437uL5TQXbdgyLSduB7DndgARwAteg0votx4S8G+
         /trU4PgJT6t+tBjH9RgbKWqmdCP94XFQjrwGZfTFD2mDcwT5Y0IfroQyB7yqsMWhJbyh
         S9/hLaicVg/ZrL+ePZghKcKh755o4Ks3QmKRYmIjou16lKi51DDsBVDrIij9eYCOPz4z
         9efw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868511; x=1797473311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJlxhE2HuhVsdjlQRyqtcwhFAUZVFvew/KlFJBGG2nY=;
        b=GigPMK9/TDi4LlhRcUYw/inSol8GPP5G5fpFzM0LDXnLNOmbFsfsWR7QQ8f8X5WeOH
         EyfR34cYdk8aHVii3dNucNf1e86GkeLvoRMBINGUaKh9ldtrV0H5OLWPCmNgND0cAwm2
         PjMGGxu4ZOnT1T1ZHEaLc/vM0HErWYPiCF7BS6ieUXltOGIopRePZKkrB1PpS5t5sUPv
         qzCtIuCiMl8nujeYy3Tri56NoTpprYTS/LSK0fDmCmxrns43Ivyt1zQWQZR4/s1ZC8Zy
         GPejMI9ByTKWPgcFknZWBKeTiAMfgSbpg4qd6tpvqAtdj6MgkySnRnr4wxGPk+yWyvjD
         jLzA==
X-Forwarded-Encrypted: i=1; AL+hErG1ok265AVOp7Sjwx+WFZXW6Wgdljus8LHOfTuZZStmRDm4LGzc33CePMQNTFO54UpZPyS2QbU=@lists.infradead.org
X-Gm-Message-State: AB4q+uETor7+AHriD5JgZyzCyWEgiTjMH8ttIXgOUWWCE+X/Hlz3ck8r
	LgYpYm68EQcHtSFlN9VmqYs19d38yCNfF91GEII90p4WxXlAGuQQ1G7ypBJmTLwKBakHngMsIxE
	Ve1p06DozwTNPSKErDVAn/duN3wotc8PxBq1ZNJvMPS2LNWesQfao8W0wJhFQeEeCncfJAzz3wR
	E=
X-Gm-Gg: AZFdTZd9i4cG691huSpLw3kgb8FHnW7Wa9pF1jAu8yKiR7ReJTkzGLSObjtuwjkk4BV
	r4t8FPYcDfp9hHbNAQBKvRKi3EsCICAoibMBKqg2G/94NdvEYArMa8yU1v3IFTpOSwoBa878Pug
	vDjjHDLVFV+0yW5jDtViaEUOVlVEoif7oOCr/TQALea1k9YBfuiSJLo/wUV+CzFZWBbQ+ks1pt1
	O4yY5awcP5rEl+yoeJBRGpf7ycx9lzlk8ynxenxeYQvolfjhRsla3N2mKw8fKAND5+Dd2IA+xUd
	h4Qv2yi9/XiL25hX0+J2SAx3FWxIiVhH9i3BkRDWfeH491DNYAMjJas8AHs4Z8DPVS/5qzj4cS8
	i4OwnATkN35BK5GQ9PGA+9laOJL9nHqwY5q247tUE8IaM0DXl5oAgfA0jC4XfAlIBbVzU8Joc+I
	6v26Tmmpcl0B+7oWYIW7q5R35cLaau
X-Received: by 2002:a05:6a00:2d05:b0:8e1:cbec:c9cd with SMTP id d2e1a72fcca58-8e4ff9d015bmr4450906b3a.42.1796868510299;
        Wed, 09 Dec 2026 18:08:30 -0800 (PST)
X-Received: by 2002:a05:6a00:2d05:b0:8e1:cbec:c9cd with SMTP id d2e1a72fcca58-8e4ff9d015bmr4450886b3a.42.1796868509597;
        Wed, 09 Dec 2026 18:08:29 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:29 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:18 +0800
Subject: [PATCH ath-next v2 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ath11k-sync-regd-v2-3-6b9a4f6cabeb@oss.qualcomm.com>
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: jw6u4OxdMQoVo4r4Olan-Mwet3DA7rDW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX8PYSVBLBdGl4
 9cnW+VXxpe1So9VQaFsRxADNs9Qqj7gbF7nlkY+1uy4HJ1V7Iwb9pLS7bkrH247OKaVvbtsDvBU
 VReq1AThE4fIsWWlywFMGJOotOHddT4=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a099f cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bTdZZHrvK3r1nMDFuMQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: jw6u4OxdMQoVo4r4Olan-Mwet3DA7rDW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX6yV2Vt4OXv7Y
 NM5YHJ9gUKvN8+iPV94FEk9RtdgLD2N+HxQKWGnqLyAzVbwuFAqiQAoQTuUAHh2Ro3JvBGBNI3B
 Qvt6w7rE7OiPspxzbSZNg0UAv5cu617cYTJoZyZGWPQ+1LOS2rw4Fsbmug17pJj/DwftK2ofsLE
 b8ZIsayVEmQGtQCaOMB6LZ1Vma3jmkoGgq/Z4NjJuQwN1nXNqbIpBjsVKx4FAfMDNaUlsraVUZb
 ctXCE1+MiiI15wLFlkZvY8IFWufo2j5bugI5TMkIKy0NssM9Kwnkg5Sf5RvRWFPQoa5nGE91R2b
 f8D/dlCJUEkXqi+1h2W/peP9RRAFIamkLZrWHkTWrAZ6vfJYggaZcEPR6UGe6/mmcMDbN05tCBA
 eYgcSBHKT4RfdzQRB7BGBCtrvX47w9FsigIzs9F3rhslXwp7nalUwbBKG9WYqLkNlbSBFqiB/fo
 Rcuvi0Sq68q2Jkl4A3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180831_840645_E5CAFF01 
X-CRM114-Status: GOOD (  23.33  )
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

When firmware reports new regulatory rules, ath11k today goes through
four asynchronous steps before firmware gets the matching channel list:

  ath11k_reg_chan_list_event()
  -> ath11k_regd_update_work() -> regulatory_set_wiphy_regd()
  -> cfg80211 reg_work -> ath11k_reg_notifier(NL80211_REGDOM_SET_BY_DRIVER)
  -> ath11k_regd_update_chan_list_work() -> WMI_SCAN_CHAN_LIST_CMDID

WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER and the NL80211_REGDOM_SET_BY_DRIVER
branch in ath11k_reg_notifier() were added by commit 933ab187e679
("wifi: ath11k: update channel list in reg notifier instead reg worker")
only to learn when cfg80211 has finished updating the wiphy channels.
ath11k::channel_update_work was added by commit 02aae8e2f957 ("wifi:
ath11k: update channel list in worker when wait flag is set") only so
that the wait for a running 11d scan or hw scan is not done with RTNL
held. And the asynchronous regulatory_set_wiphy_regd() is used since
commit f45cb6b29cd3 ("wifi: ath11k: avoid deadlock during regulatory
update in ath11k_regd_update()") because regulatory_set_wiphy_regd_sync()
needed RTNL then, which deadlocked with ath11k_mac_op_stop() cancelling
ath11k::regd_update_work.

With recent commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
RTNL"), cfg80211 no longer uses RTNL for regulatory processing, and
regulatory_set_wiphy_regd_sync() only needs the wiphy lock. That allows
ath11k to do all of the above synchronously: in ath11k_reg_set_regd(),
first wait for a running 11d scan or hw scan without any lock held, then
take the wiphy lock, apply the regd synchronously and, if the radio is
started, build and send the channel list from the updated wiphy
channels. Holding the wiphy lock across all of this keeps cfg80211 from
changing the channels in between and keeps the radio from being started
or stopped. If the radio is not started, ath11k_mac_op_start() sends the
channel list later, as it does today.

This removes ath11k::channel_update_work, ath11k::channel_update_queue,
ath11k_regd_update_chan_list_work(), the wait argument of
ath11k_reg_update_chan_list(), the NL80211_REGDOM_SET_BY_DRIVER branch
of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.

ath11k_regd_update_work() now takes the wiphy lock and then
ath11k::conf_mutex, so ath11k::regd_update_work must no longer be
cancelled synchronously from ath11k_mac_op_stop(), which runs with the
wiphy lock held, or from ath11k_core_halt(), which runs with
ath11k::conf_mutex held. Either would wait for a work that is itself
waiting for that lock. Stop cancelling it in both places.

This is safe for ath11k_mac_op_stop(): ath11k_reg_set_regd() checks
ath11k::state under the wiphy lock, and ath11k_mac_op_start() and
ath11k_mac_op_stop() change it under the same lock, so a work running
after stop sees ATH11K_STATE_OFF and only applies the regd to the wiphy,
without sending a channel list to a stopped radio. The next
ath11k_mac_op_start() sends the channel list built from the updated
wiphy channels.

It is also safe for ath11k_core_halt(): during recovery ath11k::state is
ATH11K_STATE_RESTARTING or ATH11K_STATE_RESTARTED, so a pending work
sends no channel list. ieee80211_restart_work() holds the wiphy lock for
the whole reconfiguration, so the work only runs after it, once
ath11k_mac_op_reconfig_complete() has set ath11k::state back to
ATH11K_STATE_ON, and then sends the channel list to the recovered
firmware.

This also fixes a case where cancelling a pending
ath11k::regd_update_work in ath11k_mac_op_stop() dropped
ath11k_base::new_regd[] for good, leaving cfg80211 on the old regd while
firmware had already switched.

Queue ath11k::regd_update_work on system_dfl_long_wq instead of
ath11k_base::workqueue: the work can now block on the wiphy lock, and
ath11k_base::workqueue is ordered and also runs
ath11k_base::restart_work, which ieee80211_restart_work() (holding the
wiphy lock) waits for through ath11k_mac_wait_reconfigure().

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  15 +---
 drivers/net/wireless/ath/ath11k/reg.c  | 159 +++++++++++++++------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   3 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 6 files changed, 73 insertions(+), 112 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..96dd29ae5b19 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2374,8 +2374,6 @@ void ath11k_core_halt(struct ath11k *ar)
 	ath11k_mac_scan_finish(ar);
 	ath11k_mac_peer_cleanup_all(ar);
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	cancel_work_sync(&ar->channel_update_work);
-	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ab->update_11d_work);
 
 	rcu_assign_pointer(ab->pdevs_active[ar->pdev_idx], NULL);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..ab8baba1e5a1 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -705,7 +705,7 @@ struct ath11k {
 	struct mutex conf_mutex;
 	/* protects the radio specific data like debug stats, ppdu_stats_info stats,
 	 * vdev_stop_status info, scan data, ath11k_sta info, ath11k_vif info,
-	 * channel context data, survey info, test mode data, channel_update_queue.
+	 * channel context data, survey info, test mode data.
 	 */
 	spinlock_t data_lock;
 
@@ -763,9 +763,6 @@ struct ath11k {
 	struct completion bss_survey_done;
 
 	struct work_struct regd_update_work;
-	struct work_struct channel_update_work;
-	/* protected with data_lock */
-	struct list_head channel_update_queue;
 
 	struct work_struct wmi_mgmt_tx_work;
 	struct sk_buff_head wmi_mgmt_tx_queue;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0ffb4a3b75f6..b639bd9eebf5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6713,7 +6713,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	/* TODO: Do we need to enable ANI? */
 
-	ath11k_reg_update_chan_list(ar, false);
+	ath11k_reg_update_chan_list(ar);
 
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
@@ -6762,7 +6762,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
 	struct htt_ppdu_stats_info *ppdu_stats, *tmp;
-	struct scan_chan_list_params *params;
 	int ret;
 
 	ath11k_mac_drain_tx(ar);
@@ -6778,8 +6777,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	mutex_unlock(&ar->conf_mutex);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	cancel_work_sync(&ar->channel_update_work);
-	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->update_11d_work);
 
 	if (ar->state_11d == ATH11K_11D_PREPARING) {
@@ -6794,13 +6791,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		kfree(ppdu_stats);
 	}
 
-	while ((params = list_first_entry_or_null(&ar->channel_update_queue,
-						  struct scan_chan_list_params,
-						  list))) {
-		list_del(&params->list);
-		kfree(params);
-	}
-
 	spin_unlock_bh(&ar->data_lock);
 
 	rcu_assign_pointer(ar->ab->pdevs_active[ar->pdev_idx], NULL);
@@ -10414,7 +10404,6 @@ static const struct wiphy_iftype_ext_capab ath11k_iftypes_ext_capa[] = {
 
 static void __ath11k_mac_unregister(struct ath11k *ar)
 {
-	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 
 	ieee80211_unregister_hw(ar->hw);
@@ -10816,8 +10805,6 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 		init_completion(&ar->thermal.wmi_sync);
 
 		INIT_DELAYED_WORK(&ar->scan.timeout, ath11k_scan_timeout_work);
-		INIT_WORK(&ar->channel_update_work, ath11k_regd_update_chan_list_work);
-		INIT_LIST_HEAD(&ar->channel_update_queue);
 		INIT_WORK(&ar->regd_update_work, ath11k_regd_update_work);
 
 		INIT_WORK(&ar->wmi_mgmt_tx_work, ath11k_mgmt_over_wmi_tx_work);
diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index fc1c0b163a25..f22aa78309c2 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -3,8 +3,6 @@
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
-#include <linux/rtnetlink.h>
-
 #include "core.h"
 #include "debug.h"
 
@@ -57,19 +55,6 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG,
 		   "Regulatory Notification received for %s\n", wiphy_name(wiphy));
 
-	if (request->initiator == NL80211_REGDOM_SET_BY_DRIVER) {
-		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-			   "driver initiated regd update\n");
-		if (ar->state != ATH11K_STATE_ON)
-			return;
-
-		ret = ath11k_reg_update_chan_list(ar, true);
-		if (ret)
-			ath11k_warn(ar->ab, "failed to update channel list: %d\n", ret);
-
-		return;
-	}
-
 	/* Currently supporting only General User Hints. Cell base user
 	 * hints to be handled later.
 	 * Hints from other sources like Core, Beacons are not expected for
@@ -146,7 +131,7 @@ static void ath11k_reg_fill_chan_param(struct channel_param *ch,
 		ch->psc_channel = true;
 }
 
-int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
+int ath11k_reg_update_chan_list(struct ath11k *ar)
 {
 	struct ieee80211_supported_band **bands;
 	struct scan_chan_list_params *params;
@@ -157,8 +142,7 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 	int num_channels = 0;
 	int i, ret = 0;
 
-	if (ar->state == ATH11K_STATE_RESTARTING)
-		return 0;
+	lockdep_assert_wiphy(hw->wiphy);
 
 	bands = hw->wiphy->bands;
 	for (band = 0; band < NUM_NL80211_BANDS; band++) {
@@ -211,20 +195,40 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 		}
 	}
 
-	if (wait) {
-		spin_lock_bh(&ar->data_lock);
-		list_add_tail(&params->list, &ar->channel_update_queue);
-		spin_unlock_bh(&ar->data_lock);
+	ret = ath11k_wmi_send_scan_chan_list_cmd(ar, params);
+	kfree(params);
 
-		queue_work(ar->ab->workqueue, &ar->channel_update_work);
+	return ret;
+}
 
-		return 0;
+static void ath11k_reg_wait_scan_done(struct ath11k *ar)
+{
+	int left;
+
+	if (ar->state_11d != ATH11K_11D_IDLE) {
+		left = wait_for_completion_timeout(&ar->completed_11d_scan,
+						   ATH11K_SCAN_TIMEOUT_HZ);
+		if (!left) {
+			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+				   "failed to receive 11d scan complete: timed out\n");
+			ar->state_11d = ATH11K_11D_IDLE;
+		}
+
+		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+			   "reg 11d scan wait left time %d\n", left);
 	}
 
-	ret = ath11k_wmi_send_scan_chan_list_cmd(ar, params);
-	kfree(params);
+	if ((ar->scan.state == ATH11K_SCAN_STARTING ||
+	     ar->scan.state == ATH11K_SCAN_RUNNING)) {
+		left = wait_for_completion_timeout(&ar->scan.completed,
+						   ATH11K_SCAN_TIMEOUT_HZ);
+		if (!left)
+			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+				   "failed to receive hw scan complete: timed out\n");
 
-	return ret;
+		ath11k_dbg(ar->ab, ATH11K_DBG_REG,
+			   "reg hw scan wait left time %d\n", left);
+	}
 }
 
 static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
@@ -251,26 +255,50 @@ static struct ieee80211_regdomain *ath11k_reg_dup_regd(struct ath11k *ar)
 int ath11k_reg_set_regd(struct ath11k *ar)
 {
 	struct ieee80211_regdomain *regd;
+	struct wiphy *wiphy = ar->hw->wiphy;
 	struct ath11k_base *ab = ar->ab;
 	int ret;
 
 	regd = ath11k_reg_dup_regd(ar);
-	if (!regd) {
-		ret = -ENOMEM;
-		goto err;
-	}
-
-	ret = regulatory_set_wiphy_regd(ar->hw->wiphy, regd);
+	if (!regd)
+		return -ENOMEM;
 
-	kfree(regd);
+	/*
+	 * Firmware cancels a running scan when it gets a new channel list,
+	 * so wait for it to finish before sending the command (see commit
+	 * 1f682dc9fb37).
+	 *
+	 * Besides, the scan state is driven by mac80211 ops, which run with
+	 * the wiphy lock held, so wait outside to reduce risk.
+	 */
+	ath11k_reg_wait_scan_done(ar);
 
-	if (ret)
-		goto err;
+	/*
+	 * Hold the wiphy lock from applying the regd to sending the channel
+	 * list, so cfg80211 can not change the channels in between and the
+	 * radio can not be started or stopped. If the radio is not started,
+	 * ath11k_mac_op_start() can still do the update once the radio is up.
+	 */
+	scoped_guard(wiphy, wiphy) {
+		ret = regulatory_set_wiphy_regd_sync(wiphy, regd);
+		kfree(regd);
+		if (ret)
+			return ret;
+
+		mutex_lock(&ar->conf_mutex);
+		if (ar->state == ATH11K_STATE_ON) {
+			ret = ath11k_reg_update_chan_list(ar);
+			if (ret) {
+				ath11k_warn(ab, "failed to update channel list: %d\n",
+					    ret);
+				mutex_unlock(&ar->conf_mutex);
+				return ret;
+			}
+		}
+		mutex_unlock(&ar->conf_mutex);
+	}
 
 	return 0;
-err:
-	ath11k_warn(ab, "failed to perform regd update : %d\n", ret);
-	return ret;
 }
 
 static enum nl80211_dfs_regions
@@ -772,54 +800,6 @@ ath11k_reg_build_regd(struct ath11k_base *ab,
 	return new_regd;
 }
 
-void ath11k_regd_update_chan_list_work(struct work_struct *work)
-{
-	struct ath11k *ar = container_of(work, struct ath11k,
-					 channel_update_work);
-	struct scan_chan_list_params *params;
-	struct list_head local_update_list;
-	int left;
-
-	INIT_LIST_HEAD(&local_update_list);
-
-	spin_lock_bh(&ar->data_lock);
-	list_splice_tail_init(&ar->channel_update_queue, &local_update_list);
-	spin_unlock_bh(&ar->data_lock);
-
-	while ((params = list_first_entry_or_null(&local_update_list,
-						  struct scan_chan_list_params,
-						  list))) {
-		if (ar->state_11d != ATH11K_11D_IDLE) {
-			left = wait_for_completion_timeout(&ar->completed_11d_scan,
-							   ATH11K_SCAN_TIMEOUT_HZ);
-			if (!left) {
-				ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-					   "failed to receive 11d scan complete: timed out\n");
-				ar->state_11d = ATH11K_11D_IDLE;
-			}
-
-			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-				   "reg 11d scan wait left time %d\n", left);
-		}
-
-		if ((ar->scan.state == ATH11K_SCAN_STARTING ||
-		     ar->scan.state == ATH11K_SCAN_RUNNING)) {
-			left = wait_for_completion_timeout(&ar->scan.completed,
-							   ATH11K_SCAN_TIMEOUT_HZ);
-			if (!left)
-				ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-					   "failed to receive hw scan complete: timed out\n");
-
-			ath11k_dbg(ar->ab, ATH11K_DBG_REG,
-				   "reg hw scan wait left time %d\n", left);
-		}
-
-		ath11k_wmi_send_scan_chan_list_cmd(ar, params);
-		list_del(&params->list);
-		kfree(params);
-	}
-}
-
 static bool ath11k_reg_is_world_alpha(char *alpha)
 {
 	if (alpha[0] == '0' && alpha[1] == '0')
@@ -948,7 +928,7 @@ int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
 		ar = ab->pdevs[pdev_idx].ar;
 		kfree(ab->new_regd[pdev_idx]);
 		ab->new_regd[pdev_idx] = regd;
-		queue_work(ab->workqueue, &ar->regd_update_work);
+		queue_work(system_dfl_long_wq, &ar->regd_update_work);
 	} else {
 		/* This regd would be applied during mac registration and is
 		 * held constant throughout for regd intersection purpose
@@ -984,6 +964,8 @@ void ath11k_regd_update_work(struct work_struct *work)
 
 	ret = ath11k_reg_set_regd(ar);
 	if (ret) {
+		ath11k_warn(ar->ab, "failed to set regd: %d\n", ret);
+
 		/* Firmware has already moved to the new regd. We need
 		 * to maintain channel consistency across FW, Host driver
 		 * and userspace. Hence as a fallback mechanism we can set
@@ -996,7 +978,6 @@ void ath11k_regd_update_work(struct work_struct *work)
 void ath11k_reg_init(struct ath11k *ar)
 {
 	ar->hw->wiphy->regulatory_flags = REGULATORY_WIPHY_SELF_MANAGED;
-	ar->hw->wiphy->flags |= WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER;
 	ar->hw->wiphy->reg_notifier = ath11k_reg_notifier;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/reg.h b/drivers/net/wireless/ath/ath11k/reg.h
index e3c8d3824130..a057bd7442e0 100644
--- a/drivers/net/wireless/ath/ath11k/reg.h
+++ b/drivers/net/wireless/ath/ath11k/reg.h
@@ -33,14 +33,13 @@ void ath11k_reg_init(struct ath11k *ar);
 void ath11k_reg_reset_info(struct cur_regulatory_info *reg_info);
 void ath11k_reg_free(struct ath11k_base *ab);
 void ath11k_regd_update_work(struct work_struct *work);
-void ath11k_regd_update_chan_list_work(struct work_struct *work);
 struct ieee80211_regdomain *
 ath11k_reg_build_regd(struct ath11k_base *ab,
 		      struct cur_regulatory_info *reg_info, bool intersect,
 		      enum wmi_vdev_type vdev_type,
 		      enum ieee80211_ap_reg_power power_type);
 int ath11k_reg_set_regd(struct ath11k *ar);
-int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait);
+int ath11k_reg_update_chan_list(struct ath11k *ar);
 enum wmi_reg_6ghz_ap_type
 ath11k_reg_ap_pwr_convert(enum ieee80211_ap_reg_power power_type);
 int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
diff --git a/drivers/net/wireless/ath/ath11k/wmi.h b/drivers/net/wireless/ath/ath11k/wmi.h
index b2dade0516ac..af89bc83efde 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.h
+++ b/drivers/net/wireless/ath/ath11k/wmi.h
@@ -3810,7 +3810,6 @@ struct wmi_stop_scan_cmd {
 };
 
 struct scan_chan_list_params {
-	struct list_head list;
 	u32 pdev_id;
 	u16 nallchans;
 	struct channel_param ch_param[];

-- 
2.25.1


