Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C621606A33E
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8PqU0bE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fLDx0eNx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=; b=e8PqU0bEV7As8w
	nYrKi0rpt7XXKRwibNTqwl8JQU4jQ9N3Vns0zvDRyypWto5ZdiqAIEaSL7XEuZeHB3m3+lgsLp6eE
	AVbnQaTC8c7zn18gNAdQNrIkdZ+Sdp2zmtwGh223loY6md5791Vz4/Odni4k2MkNOXnbZ78N+VsFX
	zh9HEmRRi6kkVGI9QPezbo2tTnQ/Kqe+ib1csgPRpWUxS03zRrvg/gXLiLJFWXDU9KCRsPveWg0/O
	3FIr5mkAn8gTB3ICbZFNEEaZY53ZA7YjRQj3E33dIDCMkJOIIljZGLocyu/8zbeoKKweS4sYF+403
	O2ldu2rYH7El2tUgVgHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p5-0000000Beg1-11zm;
	Tue, 22 Dec 2026 21:55:07 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p3-0000000Beet-0QE9
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:06 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2238451a12.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976503; x=1798581303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=fLDx0eNxWylI2qByt6TtdH/8GYTIbnsMa+WHJ0oXE4mJB0V69xzdfL6C4h4DRR1ixz
         k++fWh5RGR7iYfAnpAvIcAVXyBkDLh81x8NsCkU2xrPmIO98yBV/zWEa8WI7eQlNtHgD
         u3RVOI8j2qTvDCcUf8yfluYklVJaTlhD7NbOeNeKfyy64imC5wsYww+PYhg0DoKVgvoX
         q3cqrMmxcUUiNuY0ocMGoU9Uc/MXWzAyS/o0CH+bTY8e4QeFZN9cY6rKddwUJUul1tnN
         3+GZunRM4QMH60cXd3SVqHto1BORPhQtETxoxCheL3dS3qy2/zy0LRNUhySeBmAr7gqz
         O26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976503; x=1798581303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=ElARSJGkWscSxytWq2RlRZxlyQ+vrh+703VOM4OY/ze8u3T3GTAcV/3RMKf40RLB1s
         F03/EP5t91MZFGKi3QiyWIQZehvJSnhzW/EoU5+Arg7w8W4ULEyX+X9q+K2fXTTTDAxD
         M0y76g37gtjL2ObI7GWdJ5CG+Fa7WceT2hUvOUXdfCM2oIBFPByJdPDtme+33NNKPFve
         PxGjMq29QedpZKUiLWh+Y5K24DrBmofN5oVxDwTsmmInsQUBRbDXrXhebsZ/ejQE3pO2
         tu7uEz08EASSOFWz9wMGe7ngbYdzdrndvejfAljr/rDHE6u5Xd6B78i9RVaGOai3ctsQ
         NX5w==
X-Gm-Message-State: AB4q+uFNbuN0ShJXjmO7L+/grUfLxG/h705slCGG346XMWDM5uh+x6jr
	7QNIrTNw37ukPw2pOn7G7AST3E7kCDuwGBJAFO9yvxyFPRain9wWWAoLRXPs4QjEwA==
X-Gm-Gg: AZFdTZe0dQXstCsjMXi3P64mE/WX1CDsUaheM1mIDkLaa6cNnzu/sPmiGIF1OtmSGXE
	nQoN6jWJUtZZAoMD5Kb9EC6W9ZQvNloRPdTXVn2ih0BnduJR16KgYlZ9nZy6H20BcrmtI2NUSaJ
	gMoVrosF7a+QGB/9d5D/LV3CH2kD8cD32SWTrgYlsKkvR3hbaww9HkV5V4lgq3xO6r9Uhz+LN/3
	KGz4K3NalswX9XEIuczavEHKKzPNc/P5ePo0cAScI+eAQHzChlsd+VMkXk43KDSt+CgLEP9Sm+3
	qgvYT2QsrKesa+P0Hp2NeHphlzev/cAydmMBMItwPtlD82rAM8FjD0KF6cZmZO2qmoMFqtpvFWB
	blzpet7P5nJfHhg4dpjmGx80NaRIe/QtIptgRWa9s8Fm1hJopmsSGpNSTograIQcChA7Hl+qKd/
	qIpDkGyGuOqXsv0zw9uy3b0zQBVih6Ooopmi+wQkA+OPavfguGYJybSfTGIx5Bi1w1L61OqMX+j
	zjX9K72zjMuuDDa0IcP5UIgv8feby1u9p9GM7Tc0Uje27sXwMwwyZAvy4Dmkjb2kzWfuk5xKNDf
	TKacvzwRf1E2uD6ivNeiTUAscTbcJDChgLZ+EUDdRcin+B0+nqm/0wER47/ZuTXQrRUJMCl91/0
	NIHpz7rWu675K5vvWsEeglpjliP9iANnsbl60L28C63xTlJttUOnqAUMlce8+FUIGaRd3SVSk5H
	X5adxouoFcoEAXDt2TyFlYCfhgguzYz5lBYQb/KaV9gfYyoaBwB8eyRSrlhys3PkHuOs6yYHqsZ
	Oc4f4OVcFkAKscq84NU3600EELb/MnT+VKpC4H5krqw/TwoYUC6Rx5nam1yGFYBvKIvYoOATiDa
	TB3QBVJ1UMQZm9QAjDAugA9a8gIT5fk=
X-Received: by 2002:a17:906:c142:b0:c52:6be9:86fc with SMTP id a640c23a62f3a-c59e141d814mr354514366b.32.1797976503117;
        Tue, 22 Dec 2026 13:55:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:02 -0800 (PST)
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
Subject: [PATCH ath-next v5 01/15] wifi: ath11k: initialise the CE descriptor waitqueue once per device
Date: Tue, 22 Dec 2026 22:54:43 +0100
Message-ID: <20261222215457.2646267-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135505_165299_73BD26AC 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Firmware crash recovery reinitialises tx_ce_desc_wq in
ath11k_connect_pdev_htc_service(), reached through ath11k_core_start()
and ath11k_wmi_connect(), while a WMI command on a device without credit
flow can still sleep on it in ath11k_wmi_cmd_send(). finish_wait() then
unlinks the waiter from the reset list head:

  list_del corruption. prev->next should be ffffffc084293648, but was
  ffffff80075109a8. (prev=ffffff80075109a8)
  WARNING: CPU: 2 PID: 1782 at lib/list_debug.c:62
  __list_del_entry_valid_or_report+0x134/0x174
  CPU: 2 UID: 101 PID: 1782 Comm: hostapd
  Call trace:
   __list_del_entry_valid_or_report+0x134/0x174 (P)
   finish_wait+0x68/0xb8
   ath11k_wmi_cmd_send+0x150/0x2f4 [ath11k]
   ath11k_wmi_vdev_set_param_cmd+0x64/0xd8 [ath11k]
   ath11k_mac_op_bss_info_changed+0xe8/0xf6c [ath11k]
   drv_link_info_changed+0x128/0x180 [mac80211]
   ieee80211_link_info_change_notify+0xe0/0x100 [mac80211]
   ieee80211_change_bss+0x1bc/0x250 [mac80211]
   nl80211_set_bss+0x1a0/0x328 [cfg80211]

Initialise the queues once in ath11k_core_alloc().

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: f951380a6022 ("ath11k: Disabling credit flow for WMI path")
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Tested-by: Florian Maurer <fmaurer@disroot.org> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 5 +++++
 drivers/net/wireless/ath/ath11k/wmi.c  | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..767210dcfdbe8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2744,6 +2744,7 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 				      enum ath11k_bus bus)
 {
 	struct ath11k_base *ab;
+	int i;
 
 	ab = kzalloc(sizeof(*ab) + priv_size, GFP_KERNEL);
 	if (!ab)
@@ -2770,6 +2771,10 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 	INIT_LIST_HEAD(&ab->peers);
 	init_waitqueue_head(&ab->peer_mapping_wq);
 	init_waitqueue_head(&ab->wmi_ab.tx_credits_wq);
+
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		init_waitqueue_head(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
+
 	init_waitqueue_head(&ab->qmi.cold_boot_waitq);
 	INIT_WORK(&ab->restart_work, ath11k_core_restart);
 	INIT_WORK(&ab->update_11d_work, ath11k_update_11d);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..5f2412982229d 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -9102,7 +9102,6 @@ static int ath11k_connect_pdev_htc_service(struct ath11k_base *ab,
 	ab->wmi_ab.wmi_endpoint_id[pdev_idx] = conn_resp.eid;
 	ab->wmi_ab.wmi[pdev_idx].eid = conn_resp.eid;
 	ab->wmi_ab.max_msg_len[pdev_idx] = conn_resp.max_msg_len;
-	init_waitqueue_head(&ab->wmi_ab.wmi[pdev_idx].tx_ce_desc_wq);
 
 	return 0;
 }
-- 
2.53.0


