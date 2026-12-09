Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B88F606A69B
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 12:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CsZqsDVO;
	dkim=pass (2048-bit key, unprotected) header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=hGUvTBEx;
	dkim=pass (1024-bit key, unprotected) header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=OWcby9wQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ur9JBlBICLdoqw2yr0k7cwb362ykgdymob74k+guVGY=; b=CsZqsDVOfIPXAcwScHeVWrIIzm
	7UEamZAAtGDYtaQ9jHtLkB3a9Sy5QXVb3dy49AHKv2CCz/rbCRKTa3ix7aC9Xsfejk3rdYOmQgkwc
	2SvCMtZDISHUxtnoR7mkh71f+uvTCuLi6Jr0KzWw2xUpW8rZO9j31/uQVPhuqD6vT7pOMk/O5w0ap
	1LtyG8uWftlOAF3fwHFqUjpXkGicx4EYyh6JoknYeaBhiXfnFJBIy/UrDrSsGY30PaLXryCXmU8Zh
	Ed5zv2Z6FhXqc6aiI5evB3ERb4GMIHMqJ0TY+z1Oc4nZVnoVq2GIekVnD4Wxcl25A23mxlqNFzX0Q
	RrcwY+QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7r-0000000C2xo-1ChI;
	Wed, 09 Dec 2026 12:50:27 +0000
Received: from mx08-0057a101.pphosted.com ([185.183.31.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7m-0000000C2vy-41t6
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 12:50:25 +0000
Received: from pps.filterd (m0214196.ppops.net [127.0.0.1])
	by mx07-0057a101.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95lPpx2987444;
	Wed, 9 Dec 2026 13:50:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=westermo.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=270620241; bh=Ur9JBlBICLdoqw2yr0k7cwb3
	62ykgdymob74k+guVGY=; b=hGUvTBExr3Nnp1C6wj/YAx8dBJsVtNKGduyQvutm
	RxVUPcie3+P4Skjmf1Ptt1T9r+6CbV7rVYsvRRsA+uWQYuCUPI6znHUpd7v7oDhK
	hyRYmPa3YBwe7S5GADLzwejfWhekMghEUJscfTIwT7SEq9U4uIGf9ReM8lmq1ft9
	+RGv2wwbhZSDkjnH5rdOZiKZ1FoOUEdz9DBXEYXiNpaQ3nRtJo01NAcNs0JWL1v0
	T1ryoZmrjyLB8971as3ZuTgC9JxLuMRRX5HCCwH0nhdVTHyovbppgrwYJIsORCt5
	rPsq8oFqq47YBOJM0Cb+wC+zrecvPU6IarIVHIOgRsgz1w==
Received: from duzpr83cu001.outbound.protection.outlook.com (mail-northeuropeazon11022087.outbound.protection.outlook.com [52.101.66.87])
	by mx07-0057a101.pphosted.com (PPS) with ESMTPS id 4jesat8ssf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Wed, 09 Dec 2026 13:50:09 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lV2CJ0/43LaHrPqvTBm10R5CtDqNd3zEjFcx4lcMs9briyUqrugX4s8VJcfz3ZScaas4xbHShIxwLvUfPIB+Tb/bE3bYQuScptjwhsYbSP9FwiPl2ULiKgzfd1sxUSyoxBoIUlC9rLrrIV9XF4hF4RVfomVIOz193OeoM652QWm3tRJTTRqAkDP92soVOxXY/9pWAki//g5N3UBmRMzCcJsg4MQfdgZguEbyJGYW3yYOL8rsu86VDv7kigqp95ehCB/W4qkOymrWJJ+fmCB5+M+6nyVww0XpXeKgrlXanM76WFfy8ur4ONkhCHuR4X61o3Br9WQCwgs3LvhpHtjfwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ur9JBlBICLdoqw2yr0k7cwb362ykgdymob74k+guVGY=;
 b=WHP8rNLqU9lNubCml7UQHKj66F3dNRZUCI1a6ZPaiDHHZoSW5/AKqp23vL96NgVYF6WHZaxNkDlux1N/9yxqMlET40Q/8DD8GUZDwaWnUsML+y24hqOSNVT2GF0cHE353+copx9a+MYnqwKlWnNzgYIqhhheOa6uuBoeUS1vBs9ImOQvKV7/VGACTxsnptBeZfB4KWkj0WflfgQs+Dqkr9PWe5MvNh/5Giq603TCJwng5DzAFitIbDGmlzvoRqokLaXaGrUV5ojUO2naRyyc+ayPLLNI/vU5PQeWuW3gDaHxr0/LjMsQMriDHhkpHpMi+YPhgZ1DsWdV6GEZfHLa6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=westermo.com; dmarc=pass action=none header.from=westermo.com;
 dkim=pass header.d=westermo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=beijerelectronicsab.onmicrosoft.com;
 s=selector1-beijerelectronicsab-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ur9JBlBICLdoqw2yr0k7cwb362ykgdymob74k+guVGY=;
 b=OWcby9wQ9jHv+2v2jp5lISEk3ogRuEB4UVGWLVR6+1jrNlZ8bjE1EvC7t2SOmmda7rQso8+/odGvdM7ivs5mmYr3WlEyhb5+eRDFP4yYddHWByIdoSzL29F/M0Y/fO/9waBtV5ruY7ppneGOti8xiwDQuCPk3Zuf2+x5NuwWjY8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=westermo.com;
Received: from PA1P192MB3087.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:4e2::9)
 by DU2PPFD4CD67DF6.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec
 2026 12:50:05 +0000
Received: from PA1P192MB3087.EURP192.PROD.OUTLOOK.COM
 ([fe80::87f2:3c6e:bfdd:3cc0]) by PA1P192MB3087.EURP192.PROD.OUTLOOK.COM
 ([fe80::87f2:3c6e:bfdd:3cc0%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 12:50:05 +0000
Date: Wed, 9 Dec 2026 13:50:02 +0100
From: Alexander Wilhelm <alexander.wilhelm@westermo.com>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org
Subject: Re: [PATCH RFC 0/7] wifi: ath11k: support big endian hosts
Message-ID: <axlOevcLxBPfk1Nw@fue-alewi-linux>
References: <20261119-ath11k-support-big-endian-hosts-v1-0-c82fe63f9859@westermo.com>
 <20261209114627.8357-1-kaloz@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209114627.8357-1-kaloz@kernel.org>
User-Agent: Mutt/2.2.13 (2024-03-09)
X-ClientProxiedBy: GV3PEPF0003BF01.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::14d) To PA1P192MB3087.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:102:4e2::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA1P192MB3087:EE_|DU2PPFD4CD67DF6:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38eb6d2e-05fd-45bc-9e24-65256b139281
request-id: b73a1681-34b8-4642-e8aa-08df55f2f285
X-MS-Office365-Filtering-Correlation-Id: b73a1681-34b8-4642-e8aa-08df55f2f285
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: ari6D0QtxJO9N8bgkurqrMgNzkqneJRX7IEmmOp2omu2znTPEYmBnhB/UUuFM7KRm5vLyeFZgGgeXdMwd20fut4Ipj71BY0FV9NZgUa7i6XhEJYWl6U36kmXx24t5CHGyTXeXE9fzVB+AZ8svB3Ub+njpdCSKHAQxbaOTAHmBe1BUvUM0mOHgyfNAXN/tvFpuOP1qQGja0GdRtMyruitcSndEu2Y2IyL/9ApDqx/1fE5maW9rTBZQFDRKC69HQcEMd5+9f2YFbmPHzJcPu/i3VfdHMmNTjFdiRF7qT8Lx0vhSPbwyGhjrbQqZ3cbILkCkKqZuVplq7vXnlvj72ikPXIwppLYFaAAJkDOu168J9X4jUM/rGyhn1OaCeI6ZkXAYvyvrNouhxJn8ppvoIfkpGtWfh85az+95dH/gdyRQUZuQtjx9rNeuJpdrVaT5EhPUKHGJYUgPZadVm+KFR69neB1TJH+BfHRE2bNZlRlJfkah2767BtWwQbcxk/2zLV3wvprViul01vITeC7WVl8y6DgxbxxIdC+zp/GmoefUkWCLsGL435m/xHKC3HAp9+1B9Auu/uWONlsmDAF3m/Cqi0DR2YgtwtJSv76mkyQiK6YaCiB+KpBIWdoIXz/FJfFmVyOdUcPVFmIy+QniEnipLK3Rm8VBjrAlrEpuGUck4E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PiAAgLJTT6MWlVD7VUE4O8EHyvPSR/i3i/DbUamM36hVmFWBu0emNyzcx7N2?=
 =?us-ascii?Q?a+Q6S+1Rolvjx/UN+TxgdK12+vsl0AFZHtDjZGV1N18hkSe46ndiZeEeGOBh?=
 =?us-ascii?Q?wxOnPPHJvNyEqAErn0+Hmj53xVUyOJT23fWDbsZkbgRjtjSNJV6rJChtq7cG?=
 =?us-ascii?Q?6l5fNmrZugFxERs4xZCroAPb+WZaBSWXLw9MUVdTBfIqxceatQRM7GVo2+IO?=
 =?us-ascii?Q?eYmPF62zdufkl2L/+yazzcQ5l251gqNDt4n+9J9JTy0lxwqqmD7ZtgaNyDej?=
 =?us-ascii?Q?WT+vPhxEirxNsJ7ig5UKpGIhxrRQEgRXVtkyFLVrXd9G/XvK6NyZgD38jp6O?=
 =?us-ascii?Q?c6MPWpaVByDe/gtnsq2PZUUQ8vpSeqpA3kOCZlc+94vecYI1bvmD+A+AFp3P?=
 =?us-ascii?Q?DXzwBwK/oWVLWJgaQc9QUeRR6x6uiai6PtFOQr/zx+lggjf6OTLd1xp/XPJe?=
 =?us-ascii?Q?w065zmsOrHRjxYz95C8tzqbSZM5HbOXy5lz+iz4xpSAvWtqb4ETOsU5vta9O?=
 =?us-ascii?Q?sPwfpX8A73Tq7GIjYoCW56Y3zLKlKMAHqTM2EipvVHG/PZxSBxjHjySiRP39?=
 =?us-ascii?Q?Ui9TYVt0VKHx1rtaBCcgzafh10YViL/VgMS1ncVh4G2A1nszdeeaRdNRXUxw?=
 =?us-ascii?Q?BxJS+FCj9crzN39J5oAGyk2IfHaqv799UsVVGGpgsNQ4PPeWH401tgpuaien?=
 =?us-ascii?Q?Es9SbEFR2eAKxMcuLLKXDbYX4UTzrAOK5kQct/t4IYlc34mGE8MBegNtvdGm?=
 =?us-ascii?Q?yYpkymkrGJpsEXif9kucLcolYCh87m9pTvX7fL4VMq7RNnY2E7ab0OOYCvm2?=
 =?us-ascii?Q?GzOsQkUOaQh0GkHx/Ss98KDMjYfccvVMXxF7mc4zbrNtkMqYyK9LD5NoNWdd?=
 =?us-ascii?Q?iEmo5qwWFdTX2ENILcaxnskl7yzhWUjdNUfJ4z3SfBkgPW9TpnQj9p1nQ3OH?=
 =?us-ascii?Q?7teFqPNSP+mlETg+IdiYXucwdRZYSVRrNAl5klqqYJBwVyEucAqrZBVfiCLm?=
 =?us-ascii?Q?hbLcrZaJLkIMdXxcuhTqQAnTHFi4wUF1Oyun6fNinB4cT8ioa1OAIt/U1UZT?=
 =?us-ascii?Q?md4OCw5WX2IMMUrUK0YqWavEbRBNKUw7vIm3jakYuNoZ+JQscl72lvig6fI0?=
 =?us-ascii?Q?pd0n6dX/Tyzlvet6T2ttF4Gez2I1SpDTbw0piVa1AUzyIaFRdTSyOwVjfkAB?=
 =?us-ascii?Q?HdXbMSUiZK5k5tBcq3DybMINUOlrwDz3lInAgrhbJMzyRtZgQkhBVJorntfY?=
 =?us-ascii?Q?TlJPwJPDVZXQUB5a6aqYlucst8pgi6Qi56rilCNGzmkSd4VqaPigQuom7OFH?=
 =?us-ascii?Q?9lhfVf6lHFjjZ+hwvJ6WvtMXKNQU0YJ1j9M9pygHTsdll7Fu2NP4z7RW/91j?=
 =?us-ascii?Q?ltQvSm1HEk7T5n7Lg7BZBYLj9kOi+RlfbcyG5ZpDVQL/HBT0vMxjltgFAZLw?=
 =?us-ascii?Q?tZSwULlM9i7CiUPKJLaR1gAhExw9WSAvCQFJbivaU0lxVjlFSaEvlgT8Slnn?=
 =?us-ascii?Q?llUrPU02qf5EMUIIbtLfNi6KzXQhIu8AFpODA4WpZUeRZvjxl7h2XGXUmUmW?=
 =?us-ascii?Q?hDoIO2nGf6Q7XCIt33TmX2gPdjvT69jeluHzQDIV/XiB00URee5WAj6QgAjc?=
 =?us-ascii?Q?VDU6lpqQNnsvgcd0qDHOIoMcH0PktMcktpikalduOW6aQQMwFdwWfYugIUJn?=
 =?us-ascii?Q?81PHRHtR7e2pmHYpkFUvSTXn/7htRhQIWxiBuxdOw/Z8lZpKe5thdm9g5PLn?=
 =?us-ascii?Q?NRlgegIjeg=3D=3D?=
X-Exchange-RoutingPolicyChecked: ktkLPZzcpoI2CicTz31fKxh5r60EK6yU3t/B88KIRVm2hGlKsy7pOEhigFhFI3JDKoeXHiwE9e5bCT1sJXtKyFx1axTjjm+W2NVav89J/uz0R53G/4ZW/z5VYOQVnkWtMp5W51RzNEnt5PQD8OfVKvpWUoWm8rfRdpTiBA3mbZVhT7Kvi6Ijuq/XpTMnbwzf1A9y8Ua1IjaNC3L2y+jY0oj/D6xT1a0iSQIBl3v8Zkt4pY0kaydGHZnQd0k8xm0+2YZhd196y+rTAmPgHPCPW3ejeALCoc6tFnxgonXtkZsh6To3DspFaKkVvkeHpcNfvgB/+6I3/TxWei1lhpMGDQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: MhV/7olCYzum+9HYoj+i2q/GhXxGeJ0q9lFLLQ0oPEZ2iNme/vk2Y2WA3rousj3dPeHRBqOiH3KFSUMQeA3rJftX5KjdzHCmWeDgscm7GYQCdJo4GzsN5b8qKaTcxTOf2FazZMEJgoJmymfDlEa+I/js1FK6Z1nmgXNWKRcWea4Qe7EJr7azeLLGzRRRNIOELEg++oIrf37jgM9NLThOslt0CUhty2DmytxYN0yBiBLxmf/c2BxOaNPx4HjF5lbkbgtkufITb1LuEMgBjjJ+8b0rNSWk6rznjDCfB9/52J10w3vSFiyIsAGy6Ao6z4l2CcVvucnfUHD8Fu8dCCFLlYEweNsy9leGCsRlNFOX4jNwLl93eUi6M29XDS8vJ0ckQQtSaHEF4pLT/oKgXg2B0wDGMNVdNf8RDvmwdeZzGhelpH57zmzfcBTS9pTvfsZQzrxRJWi4C1BdQwZmVQ5rxRVISRp3oFPtXHH/hcxse1N/zih5ZPoYBMiUrca13Kxj8YCBmw74e5ihja9u8mFdw48aHDPWPK7GwRlcjKHIFK9+vdE4/eOg3NgMTmyYjlchw1R2ThTqWFIpdm6y1RWvhWIiHb6KFdnT/WBs8rxPJHt6CGHLrluAM+a3OYnbK+Pc
X-OriginatorOrg: westermo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b73a1681-34b8-4642-e8aa-08df55f2f285
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3087.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:50:05.0685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4b2e9b91-de77-4ca7-8130-c80faee67059
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VHrG5Hf7YOKW8/sFLATQyYnywfhtl/KGU1W80Q5IDwj30NyvPldSSrmqRELGxeiXPkKO3fSzD4Vsg3FMUdfzTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PPFD4CD67DF6
X-MS-Exchange-CrossPremises-AuthSource: PA1P192MB3087.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossPremises-AuthAs: Internal
X-MS-Exchange-CrossPremises-AuthMechanism: 14
X-MS-Exchange-CrossPremises-Mapi-Admin-Submission: 
X-MS-Exchange-CrossPremises-MessageSource: StoreDriver
X-MS-Exchange-CrossPremises-BCC: 
X-MS-Exchange-CrossPremises-OriginalClientIPAddress: 104.151.95.196
X-MS-Exchange-CrossPremises-TransportTrafficType: Email
X-MS-Exchange-CrossPremises-TransportTrafficSubType: 
X-MS-Exchange-CrossPremises-Antispam-ScanContext: DIR:Originating;SFV:NSPM;SKIP:0;
X-MS-Exchange-CrossPremises-SCL: 1
X-MS-Exchange-CrossPremises-Processed-By-Journaling: Journal Agent
X-OrganizationHeadersPreserved: DU2PPFD4CD67DF6.EURP192.PROD.OUTLOOK.COM
X-Proofpoint-ORIG-GUID: m-IYdMvrWD34kvIQNpwNP6fZGZkxW6hP
X-Proofpoint-GUID: m-IYdMvrWD34kvIQNpwNP6fZGZkxW6hP
X-Authority-Analysis: v=2.4 cv=dMgzC+Zb c=1 sm=1 tr=0 ts=6b194e81 cx=c_pps
 a=P3pk8sF5NCH/6+ARh6R6TQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=8gLI3H-aZtYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tr3XZvuDWTETL0Uaxejn:22 a=WQ4YJ39tjzx_Hbm9pN5v:22
 a=VwQbUJbxAAAA:8 a=Elq_J_z8WkaYYD3IFYMA:9 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX3Onw2fbaYDXa
 dj7woumXVj+mVeoSHN6yGUdxheUHESqPPVvSgFKQ5Tsnbh3Kjlmfm3EMP+uPj2a+36w+AGQb2Zl
 EBFTKdrRam5SSDAh2Z5u8CWU/9d1f75PPnqJ1WbmCfszVK9bj6xL1jU6jNp5OLikj9NXsZqwjmb
 avilVN4jCtTenVW4DauZfK0kcOJVOaGbwiub0mB9jST8veL466NYwXqHTszQ1LFhoa83WWDHlDN
 1fE/VkXvElx+jPc2yw/xWHmtuBFAc3f8w3gsZm9TrkAnM3qjugXB8ahrsKTv2cuMLW+XvQnUJKR
 SPtNEqw6zVu6ZLvLmuDvbDMi7gnVg3k9frfWgE+mMAIngI0hcJtX1zp4FUFGLonSTQRaiMUH6Uv
 oyruG8NzenyuT676TQtM3iff/w9qcImou3G/8mPN8H+BIzwGAMRnrL6ytvLaNTaW0KvHFx+cEba
 onn87RglD0Qyp5HPZWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXwHuqaran7MH7
 Gt/JRkpQXKMTMAcDsX4N8yWgtZblT9RedOuJC867jIPK73R2Ss174wHpd9GF+FGieDfc1MOfrOE
 HB8poNBLSrBl5S5awonhuqBd8JaIvvk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_045023_278295_9595E339 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:46:25PM +0100, Imre Kaloz wrote:
> Hi Alexander,
> 
> Tested on a big-endian MIPS64 Octeon (CN7020) with a QCA6391 on PCIe.
> Without the series the firmware rejects the wlan config (QMI error
> 48); with it the card scans, associates on 5 GHz and passes traffic.
> 
> Tested-by: Imre Kaloz <kaloz@kernel.org> # QCA6391, Octeon CN7020 (BE)
> 
> 
> Thanks,
> 
> Imre

Hi Imre,

Nice to hear that! Did you use the latest ath master branch or the base commit
mentioned in the patch series? I'm using a QCN9074 over PCIe on my QorIQ T1023
platform, still running a v6.18.55 backport on OpenWrt. I hope more testers will
be interested in supporting the upstream driver on big endian hosts.


Best regards
Alexander Wilhelm

