Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2977C606A31F
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 08:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x1zaf7d3;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=b0QoFKXO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1hLueyIB1FxvLfd3yIgahqhoaLMpXWYJ/gAfE/6qpyI=; b=x1zaf7d3UEruMtlYIypIrIriiA
	rdVTOrgcOKWEvQdR4Bct9BV5Safa8fZ7XxxGI9jByv2IGuTp90gy8uk/PAh9bk0nI1aJEA6yabbfC
	+ehY6mT74u6nDq6Gydt3voACaLhYVCeSw872powE5tzHqkr/bEkvdwppHTfnBXXHZzF3rlzEDXE1P
	7vMnm/29FLppWRzIs/+iZmZtuN51rLkUq5Pd83TGhQ5x0jnW46tXtShS7U5Jfmup535u2xJJB3Yd2
	EosBxuPGeRr+MOpj3DRFxMm0y3h4Z0LpRB+kwbKZUMuP6EmySKMKW18VSlfC/znG1KOmdCy0uIuZa
	u6otPDvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7pI-00000003Py9-0fFl;
	Sun, 06 Dec 2026 08:42:32 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7pE-00000003PxZ-0XvX
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 08:42:31 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdee2001;
	Sun, 6 Dec 2026 16:42:14 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jjohnson@kernel.org
Cc: kvalo@kernel.org,
	govinds@codeaurora.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ath11k: Fix potential IRQ array leak on MHI registration failure
Date: Sun,  6 Dec 2026 16:42:13 +0800
Message-ID: <20261206084213.2450967-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24a849d4d03a1kunmd820cd9abe525
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx5JVk8eTBgYTUJJSh9DQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b0QoFKXOMJDe61WwF9fLv1lue6hvjU9nr51CUh7OryWWEYDz+KAKJrb9sM8EuqVKakI4Y6N+dqfJx1Kt4lCFqARuZycYIAOhr3zi+a4uMbXwF53aFPy7E8OT4w2OcPBTYoXKUaO3xi3JJk6sg1o8xO50KloRTeRO+n+eEO59AHo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=1hLueyIB1FxvLfd3yIgahqhoaLMpXWYJ/gAfE/6qpyI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_004228_429174_477881D9 
X-CRM114-Status: UNSURE (   4.82  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IRQ array allocated by ath11k_mhi_get_msi() is owned by ath11k,
not by the MHI controller core. Registration failures free the controller
without freeing this array.

Free the array on the shared controller cleanup path, just as during
normal unregister. The pointer is NULL before get_msi succeeds.

This issue was found by our static analysis tool under development.

Fixes: 1399fb87ea3e ("ath11k: register MHI controller device for QCA6390")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..134a75450bef 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -416,6 +416,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	return 0;
 
 free_controller:
+	kfree(mhi_ctrl->irq);
 	mhi_free_controller(mhi_ctrl);
 	ab_pci->mhi_ctrl = NULL;
 	return ret;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907

