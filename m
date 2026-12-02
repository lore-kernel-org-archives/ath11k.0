Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C51606A32C
	for <ath11k@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KsULSs3y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjOOLj7x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8sDi/XTLe3sDYUYF5ZAFhJCwApy6m2LjxGKVUEdyb3M=; b=KsULSs3yw/8zfb
	l2ARI+YRFNEr+qZ7f+r/Dkla2ahGhuW8exWYf7rbT5b0NWSODyDQaPJ0LbYhCJX6GRJjqVCPP4RtD
	I9mi99AXAbG9lR2zi0jMZyA5TZ89tWWrYZiCT6ras+bdmrq/Adwkg5HX6kFTe7YwFxQGctzbVGoIj
	fBCAx8tg+xe17pXGylQ/0B4g62o7TYJnSRjspYko68cNyt2EnqbOvXWu9tJSVofXmm8rvyXyWNMma
	gNgCVJV/xg4ic4XEtKpnCR4ja0Oo1Sv9NbtKGnoajdFwlvVGhaMo5ZtzHQwbolv4S0kZIrFUuAH3Y
	e9ccpgkw0aRfkCKGLB3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhu-0000000BdQj-0Ott;
	Wed, 02 Dec 2026 13:49:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhs-0000000BdOU-2tX9
	for ath11k@lists.infradead.org;
	Wed, 02 Dec 2026 13:49:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28A9662499;
	Wed,  2 Dec 2026 13:49:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D341F0089C;
	Wed,  2 Dec 2026 13:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219351;
	bh=8sDi/XTLe3sDYUYF5ZAFhJCwApy6m2LjxGKVUEdyb3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CjOOLj7x5gAbtn9q76wOc8amu0A4exyZhG2usAgWYvgK5pYe0dYhxpJGbUdY/pzIq
	 qn5j/WvFLU0cYEbZJFqCl5CQPYUYrqiDD5e6rNkDlWqO4HMlekH9nYIpq1ZVa1m6Y4
	 LTaBZRW97sBiQVI4u1c7OHBty5AJC0W/yez2/Nqb65iTBzUc+daELcE8j/KRgxUxIS
	 E7u4teaEeV8gRZ9xj4pbnX1xAEgkwnVt1jgxcXHmLqOpnzYPPc/sw4k5jYx/RGa99k
	 euTptikFORXw08PZjYuTK4nJ496MEiwQHp8pl0U2hnwYHE9c0ClRRBn+XpNRF/vC/f
	 It8Pl9Bp3FT1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	jjohnson@kernel.org,
	quic_lingbok@quicinc.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: Re: [STABLE REQUEST] wifi: ath11k: signal strength fixes for 6.6.y and 6.1.y
Date: Wed,  2 Dec 2026 08:48:28 -0500
Message-ID: <2026-12-01-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANTW0ypcrw2+BAqVKWQ6BOY2eUDK+D47aXuO1zuwZ1VaYwyvVw@mail.gmail.com>
References: <CANTW0ypcrw2+BAqVKWQ6BOY2eUDK+D47aXuO1zuwZ1VaYwyvVw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please consider these two mainline commits for 6.6.y and 6.1.y:

Queued both series you sent for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

