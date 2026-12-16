Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B5460A263E
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 16:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1xPyg3m;
	dkim=pass (1024-bit key) header.d=etik.com header.i=@etik.com header.a=rsa-sha256 header.s=20210927 header.b=g4ln8BwX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=; b=N1xPyg3mWMInSM
	eZCzyPFEAqKkxhGCKSkR8emk1GNxJhAKAWZryn416qJoSyWEes285Y8ZgQZ0URWgvJrf/JyHsRxwP
	xADjHR95atZXRfuxCGSuQwpMxnT7cVysiR8kSxgAlgGaz9ScUDFKV4+xX2LUwLnHhzo0OzGdFDGJT
	0y7whTAYzEUTiy+/22crqrE6dKRCkSVRec9mrXjcsVn1LwxRCORbQN2t0mE08hlWjY7F7Em4m88mj
	cCSbN5EEu8olBZ5KFPoW9QPw4CVcqeVM5cF5VMHR3ZIaz72o6F+WmvoozhJl7TCJEkdZrELb1rju0
	aMBhgdvtMu075Pr+8gxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsJN-0000000EVaU-1qTN;
	Wed, 16 Dec 2026 16:57:05 +0000
Received: from smtp-42a8.mail.infomaniak.ch ([84.16.66.168])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsJJ-0000000EVWH-0diJ
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 16:57:04 +0000
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqKp03DSTz1579;
	Wed, 16 Dec 2026 17:56:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=etik.com;
	s=20210927; t=1797440216;
	bh=9h6fhDMkvn2/2PKOI73f0paSQCqERIzQVwq95N7pTBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g4ln8BwXQFZP5sccqvlAOPnUmFLcrAVHRICMXq3HIgXQTBYihYvC75dlAgDdQfwj8
	 VyWX6F7SDAqLgU9x2yc/AfUhbdWwUnswsD61Ta9qsFKtKGgv7h7ZHfn/rxbpXaavQI
	 RyL5LUYqLf75HchWiaOYrsF5HB71MJ9x04FHbvrY=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqKnz321yzMSV;
	Wed, 16 Dec 2026 17:56:55 +0100 (CET)
From: Eduard Hart <eduard.hart@etik.com>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: use smaller DP rings on low-memory systems
Date: Wed, 16 Dec 2026 17:56:27 +0100
Message-ID: <20261216165627.123-1-eduard.hart@etik.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20260930165052.4998-1-eduard.hart@etik.com>
References: <20260930165052.4998-1-eduard.hart@etik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-ID: :df975dad7d14b05:ham:e0a7e91052d2b43
X-Infomaniak-Routing: alpha
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_085702_332422_3E53C281 
X-CRM114-Status: UNSURE (   5.27  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

gentle ping on this patch. It is the last missing piece for Wi-Fi on the
TP-Link RE700X (IPQ5018 + QCN6122, 256 MB RAM) in OpenWrt: device support
was merged there in October, with Wi-Fi kept disabled until this lands.
Since I posted it, an independent user has also run it on a second RE700X
with both radios serving clients.

Happy to respin if you would like any changes.

Thanks,
Eduard

