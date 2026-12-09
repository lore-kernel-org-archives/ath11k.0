Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAA9606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 11:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onePGOA0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLLzA8Cw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7uqkv71rjdq0yjWlQmUxDpPowdGcBgHqVqSazeTBS+E=; b=onePGOA0ISfcPA
	k5GqAu3C0JhXXww1oyO6geJOkHvjcexZnOeK+ljNmxxRdEi+/D8I6TbEnVQTbI6zUpikRx21KQK7m
	ieG6hthIUgj6xNI3QBWDMHJYrRpK1Wqo/pYW7QOD64aGwgi1np/Do/V6amJ30vSkmZRutbbBBPTBa
	tIKG8+sksdQr6P2rT50Ntf8rRy+dnW8uNruO/EDsF4NiQUzZz816HMqb79xnrucO/H6mQkaRVHQEu
	Ig6xI3hAV7OP4LygsGmUrm9hqcMK9hnEyoYrNCRLTKAlBZP5bsNDkDJfUEjQt53E0TW0KUyi6fCRe
	8f6x1tWlgz9l1iqu2hlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG82-0000000BuAJ-3GcN;
	Wed, 09 Dec 2026 11:46:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG81-0000000Bu9w-1uW6
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 11:46:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3E0442D81;
	Wed,  9 Dec 2026 11:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F3B1F0092B;
	Wed,  9 Dec 2026 11:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816792;
	bh=7uqkv71rjdq0yjWlQmUxDpPowdGcBgHqVqSazeTBS+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CLLzA8CwaIGiHUYCiaNXYiZGHd54nGosQb0iBSdqm5xSKxb5NahCGvKxF9lRX01RA
	 /+JVDP7OIO7rYC7NwXwH03KH3lVV+rD9+uKi4pXJ2yK2DReSbmvNX/7KjzF5JJaS5O
	 dnRZMQJwbC9rwz1vKeI+Ap3axqE2aBuR/97TMR2Z2hDfd9fQrBBvGIGP1hEtDUQSCC
	 M6P241wXNDSrFS+k91it1KKoyd3iQ3ZR7KaYrrU2LjwX/gILPeew+JwMCE1HB8VQKz
	 7PByk/iEC407/OW1GBcL4aOAH14bF/cXyChvAJC86DuvkYshntGwRndO88gCiQhsPf
	 g44V0BbboQ8mA==
From: Imre Kaloz <kaloz@kernel.org>
To: Alexander Wilhelm <alexander.wilhelm@westermo.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: Re: [PATCH RFC 0/7] wifi: ath11k: support big endian hosts
Date: Wed,  9 Dec 2026 12:46:25 +0100
Message-ID: <20261209114627.8357-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-ath11k-support-big-endian-hosts-v1-0-c82fe63f9859@westermo.com>
References: 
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander,

Tested on a big-endian MIPS64 Octeon (CN7020) with a QCA6391 on PCIe.
Without the series the firmware rejects the wlan config (QMI error
48); with it the card scans, associates on 5 GHz and passes traffic.

Tested-by: Imre Kaloz <kaloz@kernel.org> # QCA6391, Octeon CN7020 (BE)


Thanks,

Imre

