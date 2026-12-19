Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E08606A682
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WakGEYVr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YCKwF1VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=; b=WakGEYVr215WsQ
	6AUG5LGhW8oMMJ0OPNijMXFRgTMwlL98rNeBAGWX5lteM49VEFGKYz3f3/xqjLwOzxZ0nBvJogLcO
	V++FzE0cvuHGVb9xB4LJzNYDN41yHxF8Icrs+vKdGy4iwjmM/Jl0UqAMmdmz14HPSW+ClofiJU6QV
	W0J3cn/2TIqlYLQSOd0xkwHHakBBLgzf94+B9wmBKSgL3UzNHj1u+doxUFUnklMzBJddMutfvZZiW
	fpICDF2ZwEcl63nnwpbZZDRxkSDp7wsabcLo1LLj5fOiqqbC6TdQmeUNAW6d3Jv+UclDQY1h6YvxI
	8m149q8xdZfTc3QAWYtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUZ-000000048aJ-1cK2;
	Sat, 19 Dec 2026 06:00:27 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUF-000000048Fh-1mqy
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:09 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c56ac34384bso373006566b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660006; x=1798264806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=YCKwF1VCXBfTqocVmrWrLTqCT4CdwsDb9O7k8jaMMkIHrqwd3d4jRvxuESZ5P/kVCP
         XRShr5FBHarjGiC9+Kig2bF4rEUsJXjBxRjQyTRqXoFiCd0cRaRNMbe8J/EAuZJqtbUZ
         Xd/o9+8KVV9rdxVLSzfDshsxKMnHTvixbXwmW4eGIrEYRa+0XFZGtq9V3f07Jw27w5wZ
         LpOV/A/GzoTyKXHntJpiehe24kSWRsUlXIQR6r+iWG27Wj3pxUwk/twKoFvT68iUszF9
         e7TV6Kk9JYaUqUmCLwYWyDV108Lmpn34To6izZn9PtoZABq+qfjRb/6caM7R7W9OKEjU
         Mt3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660006; x=1798264806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuAYQN4DoMxiFbPoxHY9fTBvllhBAST8Js/edyBmIxA=;
        b=awSTTDMuOi8FEGI9iNFkVrApctzNyOgSXk66mFjGnYi7fc3zXirjsWiBl1zGW10UZe
         qmC59HF/4tJoYLMM5/Hds9DttXZG1W9+yKxqgpncWnrMqx8mM8SEuCDX5BAuoVeOUTwm
         O4ANtuZpD+EzIk3k45Nn9TnGGRjR5GT74d8/2MlJxiKA8IE9tyVem/Eh8xNP+BhWLc9u
         lcWGsiMYVd0o6TOQr08Mfvw9lvaAh3xzVLRabcZazq4l3cfDzkSIaSSV9sYXpNah0je1
         4TBRfSZ2dXtx2NWtiCLEjAz4iLiJ7IjueqnCue+8joHjm1doJ4NZx0wZFPEYIoQA2j4d
         deKg==
X-Gm-Message-State: AB4q+uFcpLLfnZAyRkBlccpebPfGKzX2F+TwCk8bD+RymPqIKtTNrN3f
	wTvVDuN4MfocLgh/zHuLbDtTXHmzHud4UV+CUU2gVR7r7qEmaHXcz7UYgqhQw8bWPw==
X-Gm-Gg: AZFdTZc0w8pmCIC1tff6qUp9HE9W1143ncquY3l1qQ2K7NuWZmMA+71JzD1JrWf6oo6
	S7HWCC9Hc4tgq7HCBYkj4ibUNU6+S3MmVA3n1hXPIdyFA4oxc8Va7Me2/1KubT3QsddeuqRaFnm
	2LdZxgySQoXKk6dwCRrQamwB8MYIvwdEUix0hODB2jAG7ofywBYID1WJj6zHwaDnvavQ7j/gKJu
	jD3zrUyt3pD+LWcgD/HuR3CsiOKf0fmjikWT6JU8Io2vzG2u46msBbMbkcp5xfnuoGMlmEYrGF7
	gaJCZ3eCF38OQVRFLsoRj7L9zet8LjB/zLCHxk0Jn6Ee/Vwg3nt24sx1mXrAOXGTFapHG+jlrqe
	DYTs4ZtoVTOBSHGS/t+siTsLzdyJjUt7ZiSfLAwzd9fJ447eCGRMmUMPSBNvu2oO2BRjTCxhkEI
	UwdndvXNI1Mo39IBzJIatIoaX8Hrn/oG1aDx0PuMIADQUhByZgdfFLso4fQIig3ZiIhueqT6Km1
	NEDpGs+cEqe1e6PNaF/IYWwIeKqR33oCPvbVweoqcYI7QxdOBkcSwJ2ygxV6zh0PTLM0iCmmDpz
	DyPs16oFxQjRu9N+i1ix7JUwL9Qq59X7Yw118UycUjPf022nSdIMcsMV5BFL8va6IBuoqVTylSP
	wWPfcdkrJ3E80fYSW+7dMsr9ruPBjeFFUhVDvZqLv3coAB+/Z90oUrrujNg3ld0Fi+Dg75oOH8Q
	hhwrr8IdP1l9KxodLPi1dFGgImJbBLonpC8VUK/8hznJq0BYUvCqLgOvHYfmbLYZnIyFRV12DK5
	Y/duugkqVNCIPdQ56PDbtH00loLd58Rc3VOmjlL7PzREpnVjDVOJyvUNERQflPiFeJ0/tqS8lZS
	qIlo7FAoOqzf4Zmp81Z9oP/jqgPub+UudWjNvfJnG+CTM0M5wCqnq9g=
X-Received: by 2002:a17:907:3fa4:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c599c69a67amr26387966b.24.1797660005793;
        Fri, 18 Dec 2026 22:00:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 04/15] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Sat, 19 Dec 2026 06:59:45 +0100
Message-ID: <20261219055956.3803827-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220007_554545_622D9312 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index 2668472fda192..bcbbac096003d 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1200,6 +1200,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1228,6 +1234,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0


