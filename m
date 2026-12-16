Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890EC606A31F
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CdaFD0L/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d1rjMoJ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LC0Pggt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=; b=CdaFD0L/ezwrSeKbJ8UQJgmlNp
	HPb4r3Fa64xrNop5Vn36WKfIMUMj0DTH3jqREJtbqEJNfZIf9h3Pe+nmd07eOLvRjBwoYoy7H+GC4
	cdoHQhArvPg23VBhfbS+fVsj4zWhT5g7gWPkBMrhWxrFy3UwNr137D4Eg2NpRAuOeSWfEPZmkvuc2
	K0DckpaM51+1udAdBVhw6TK1DegTtpQ8Z6uAvMrtcmjJ1d8xKE6HtPkylDxJMi+wza+2PfegpfERJ
	VTrUOBNIA1gfqPtk1PsdKJ+3l7qvSMVAURcZYGEYKFhrVveVj0SXK8JcV4aRvMzD0YBt/NxDWHwCJ
	MfCsTK4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlTS-0000000DAw2-3n7s;
	Wed, 16 Dec 2026 09:39:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlTQ-0000000DAvQ-0YEd
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 09:39:01 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B92c3805332
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThB
	MwLen8pk=; b=d1rjMoJ7v+CZqxO9s5kH7wDpiAzO34VvKrKse8sZ5NZ1CIgXOKk
	zBSjFrWlPvp1FYpdzwV7QGK7Z6UAz33kYFSLbXf9dBAx7aaLzzSR1Qs51KSC82Zy
	oEk4+Waz549v+5E16PF9clOSsuonU2OjBeLtuR/4JmjP0TSFo5Dseq/gxaERyMWM
	n3rmTHD1r5ef+UwIll1zRBaE9fu4vqsd7Ren2owHYARqG0Sf/lSjrkKUcY+bOzcd
	dklqiz8Yiv6OBzAEBdF93jD1ZBliPEICP60w4T8nXp6IupjEW1srou3DMCkE+xi5
	0osHE6F7bW6WpHH7BpTSg2qWYXkGtdLKJ2w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1uv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2470072eec.0
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413937; x=1798018737; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=;
        b=LC0Pggt5GI4DRI5xyC6RfBR+tfznQY1a8BsoCdR6V+1zeTkh/Wyk09sjqjPUsAGf1G
         I0OdCgWdaWS98qugne239psZ5r57tS3uZTgChi3ylGGZXGr+EJZ6/NUO+FeQfeEQyzWo
         8SeqVy9YrCGwOIuXM2XwfCnWZHm5QOXQ2PiAv8TeZBD/mWXzAa1loAx8xXor9Bae0XbB
         e2vh0Y1XIA0vCVxmrka2Wjk7Y3tPtXbUMgeR2TfwfeeMtYu74SXNy/M10psfyV5flVkX
         sf1sewKKIRuEsUUY1RiXlkaGd+8t4MIhW4XRYS5odjOEzBqD8vi8ajv5vhyOZsAVQmpi
         h13w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413937; x=1798018737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=;
        b=1KXlqmBDi5ubyJ0ubEubbW3iwmN9ii734sqkQZmJgcEhFQzm1NGQTtNK4ivIvwpROr
         xLFQOnOczqcDX4OWZie09ZoNu7s/Wb7RwAa9YsYDXA7mVsEopMU3U/1dAduxzrJos4Cd
         3z0+JwcqImxPMJnKRpTZV/wKcQJNVdf7xTDD77HaaN07IRHTOnhpAU1vwgofWQyKhdcF
         UIkEVArYrVgiaB7pIJ4vnBNk6ftdN/HWzLuzy9bLo4OOpZy3hXwr4TF79f9sFadD6yO5
         47of1PIs1I6MQodKmQFBJ2XfkkigSYmyV1f4F4MoEnj+tyHUJjobME59b5ec3IR5QxFP
         vIRQ==
X-Gm-Message-State: AB4q+uExfwBzeryYhttpjMBiEQ0GqMxNY7TQna+Boquk7emETA+Eq8UE
	zIlKPA+P10iv0Ae22nq5UUm8aatlBDg7oh8DpkpgTC1JEoeWzmDEFhfhS8mcGIoQH0TB4xZBtqC
	ZsoTlhkiOCJCNpSZ+OLyPIaXMMuRC+HoV4qq5OTxR+A4ZN9WcGAzy18PGz/F9lo0xFKKqAUN6
X-Gm-Gg: AZFdTZeRXwwDSYFemxvCcEO92femkEW6Ehb82tYe3GHXgNkHETIuwPLJAQfbZ1EZ/JN
	Zi9EgRZlPGDA40as42rc66DcRk8iau5a03namAjle9lKrrhN/0JRNNOujMck26AkkmP/3SYD1MD
	TXbAF4Os9D9MJ653Uj8nve1QsV95tCjHQbnNnWziyASAF8tHfNbKhbFNSCwHFUWtaRIQvGvkxKG
	oDjE0lwiMOLOYEfYSUtUi/XpbTpoKL3knVS72fDNtToqg1s/f6zL7SgGQRAKsDidc2rZ8+hk3tw
	Y3xWTmJ4q+DVqFsv74FQC3DWtXG2KknTUd7IhwxB+YQuAztNiXvfr0vISzXardayOQ+avwoKSSx
	CbVWXoxLzrRuBdPfkd4K3lah8UBPMgGtu41we8sO7T8gn/LqyaRTErht/lzGTOAqmloM1lfKJSs
	dgEBSdJTPMqg3ee8Ldc49hb2GgFhqWqeCvD1IYyXy0
X-Received: by 2002:a05:7300:640a:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38a540d6062mr2725325eec.16.1797413937233;
        Wed, 16 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:7300:640a:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38a540d6062mr2725281eec.16.1797413936636;
        Wed, 16 Dec 2026 01:38:56 -0800 (PST)
Received: from sdciot-sh03-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm10563440eec.20.2026.12.16.01.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:38:56 -0800 (PST)
From: Gaole Zhang <gaole.zhang@oss.qualcomm.com>
To: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        jeff.johnson@oss.qualcomm.com, baochen.qiang@oss.qualcomm.com,
        vasanthakumar.thiagarajan@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com
Cc: gaole.zhang@oss.qualcomm.com, gaolez@qti.qualcomm.com,
        miaoqing.pan@oss.qualcomm.com, hangtian.zhu@oss.qualcomm.com
Subject: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer setup/teardown mismatch
Date: Wed, 16 Dec 2026 17:38:03 +0800
Message-Id: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225c32 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=my5vYXnmnFMK_WMpLRkA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: aI08P6CEu0x8FCW5I8eRJ7c8592qTnfb
X-Proofpoint-GUID: aI08P6CEu0x8FCW5I8eRJ7c8592qTnfb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX9oxrM6pML3YN
 ydP/j2km53mlDQsl8esqge4H0nlYIVFMbSGffhthli+8Ou/FdC8nr9j1hHgBRhxlcb8uw8mTYKW
 jueOvRd4/S8vp7fWDeB2zR8E/L1HzLo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX21tVaxVLlels
 M5y1xHH0692e5JVNE4gQtK7c+Bs9jgjU78ogVcK+mHRHsacoCPH+KOqhTMbg3ujk/Y7UCvZqGwf
 OO68e7S0TIxm2IcRf3VCXey3DKua+cnSqjnIkoYEbPFxL97L7Vi9o1psDuOZzjGBhqj34gQXDfp
 yjW97ta11mcqbfVCgcF17edtcuYFI/p0yh3cafHFWUpyfHyUKxLVUuyeo/nrIB4C/7+w1jWnl4+
 rcxOMcbsUwxOKCOxGwxlw1amP462/0jb/Xu0p6hjtsycnxgzIHWwRV0A1sr1crw5Ckn90fkN2ZN
 UFAZcJM/HQOBqvUawXdG1Vg9yMNmASlGj2CmcufKAYKbHVTNMskEOMeWvpCLILoH1Ssjbw/vswu
 PZ20akYSW1e3vSl8HTZyjPCEd0gdHZffhsTbMktw+objRS7PB8Ja9zFAV+Jux7L2xDrP9Qvmjyq
 EPj/g3DDLeBZsf6iqUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013900_289341_280092B8 
X-CRM114-Status: GOOD (  18.43  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>

ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
!rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
allocation can complete without initializing the timer. Driver removal
then calls timer_delete_sync() on the uninitialized timer.

The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
error unwinding if RX pdev allocation fails before the timer setup.

mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
can fail, and guard it with the rxdma1_enable check. Apply the same check
in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
also access the timer, so the timer is only set up, armed and deleted on
chips that actually use it.

Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/dp.c    |  6 +++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c | 16 ++++++----------
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b904b..ba1c01b19f70 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -876,7 +876,8 @@ void ath11k_dp_pdev_free(struct ath11k_base *ab)
 	struct ath11k *ar;
 	int i;
 
-	timer_delete_sync(&ab->mon_reap_timer);
+	if (!ab->hw_params.rxdma1_enable)
+		timer_delete_sync(&ab->mon_reap_timer);
 
 	for (i = 0; i < ab->num_radios; i++) {
 		ar = ab->pdevs[i].ar;
@@ -916,6 +917,9 @@ int ath11k_dp_pdev_alloc(struct ath11k_base *ab)
 	int ret;
 	int i;
 
+	if (!ab->hw_params.rxdma1_enable)
+		timer_setup(&ab->mon_reap_timer, ath11k_dp_service_mon_ring, 0);
+
 	/* TODO:Per-pdev rx ring unlike tx ring which is mapped to different AC's */
 	for (i = 0; i < ab->num_radios; i++) {
 		ar = ab->pdevs[i].ar;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..47b6b5f8172d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -306,7 +306,7 @@ static u8 *ath11k_dp_rxdesc_mpdu_start_addr2(struct ath11k_base *ab,
 	return ab->hw_params.hw_ops->rx_desc_mpdu_start_addr2(desc);
 }
 
-static void ath11k_dp_service_mon_ring(struct timer_list *t)
+void ath11k_dp_service_mon_ring(struct timer_list *t)
 {
 	struct ath11k_base *ab = timer_container_of(ab, t, mon_reap_timer);
 	int i;
@@ -624,14 +624,9 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	/* if rxdma1_enable is false, then it doesn't need
 	 * to setup rxdam_mon_buf_ring, rxdma_mon_dst_ring
 	 * and rxdma_mon_desc_ring.
-	 * init reap timer for QCA6390.
 	 */
-	if (!ar->ab->hw_params.rxdma1_enable) {
-		//init mon status buffer reap timer
-		timer_setup(&ar->ab->mon_reap_timer,
-			    ath11k_dp_service_mon_ring, 0);
+	if (!ar->ab->hw_params.rxdma1_enable)
 		return 0;
-	}
 
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -5785,8 +5780,9 @@ int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar)
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab)
 {
 	/* start reap timer */
-	mod_timer(&ab->mon_reap_timer,
-		  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+	if (!ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer,
+			  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
 
 	return 0;
 }
@@ -5795,7 +5791,7 @@ int ath11k_dp_rx_pktlog_stop(struct ath11k_base *ab, bool stop_timer)
 {
 	int ret;
 
-	if (stop_timer)
+	if (stop_timer && !ab->hw_params.rxdma1_enable)
 		timer_delete_sync(&ab->mon_reap_timer);
 
 	/* reap all the monitor related rings */
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.h b/drivers/net/wireless/ath/ath11k/dp_rx.h
index f69d9301e0a1..b1fd8b3569df 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.h
@@ -65,6 +65,7 @@ int ath11k_dp_rx_pdev_alloc(struct ath11k_base *ab, int pdev_idx);
 void ath11k_dp_rx_pdev_free(struct ath11k_base *ab, int pdev_idx);
 void ath11k_dp_reo_cmd_list_cleanup(struct ath11k_base *ab);
 void ath11k_dp_process_reo_status(struct ath11k_base *ab);
+void ath11k_dp_service_mon_ring(struct timer_list *t);
 int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget);
 int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 				 struct napi_struct *napi, int budget);

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.34.1


