Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150398;
	b=cMVt9JEhKw/brnc0BmavZ1h4ejseB3dO5Fyx9x0Ue+pWp1qUgCrnB/jDmnpqbEJ1eBXl
	 CeQTqAu3SkYtlUEygbkncoIa4CE9NvcX1uoTZCqiBWQ5hTi2VNdsxiSIvzuLiZgHb5CYf
	 0JIwFzENI0GiOyyga+lYorpEAVoiK3Nc0Um6B6jaGLfxOpUZwZBLhjmzxx9q2zPJ6QHPk
	 cEf8DiVWbr57oRoyb97F//cmIZ0B1TAo0MMJEHBnZ2MKb6qjm0SurHzTIZ4NUnRyB6iIn
	 TOoFF5M2w0Q2PCkh8zAPIYX/fQfcuqfI5ieL6Z/r3A4ls64mIh/sIuGV51AUhzs48wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150398;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
	b=IBVO+YbwIwSZwAzVWjIHoPC7Tol8KFA+RkBbxHyKYovTplUCAvoKPlsEoZ0EQlsBzN6P
	 dVZGZ/WDwBKawmIYC19E/98xJcQrIlCCnCR99acTsnGYyiXfuYhookgpAzNMn04Lt8aWE
	 UM/EpPLFOVm08Ncm+16Y1KCjzM3sba19vga6pu7y4/vFEWRkJXC3elU9TJvKvr0btcjmg
	 VMJT3vvWEJbg0no/JCgpRsvpR7B7cMKBeaD08ZPJ3j1OASRXMlsp9ZJCzsqJZcTYSW7nP
	 5vt79CqBqRgOnvAuAeZlwKsAhkbPP6Aksc8+DAr79H7x+8F3iMA1c2T1M83/fgp3fsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUXo0CF1;
	arc=none smtp.remote-ip=95.215.58.70
Received: from mta1.migadu.com (out-70.mta1.migadu.com [95.215.58.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913BA606A332
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 18:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913BA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUXo0CF1
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796150395; v=1; x=1796755195;
 b=vUXo0CF1rzJIcUVLZz6sGER+PELofXD291mfMiVQy8dZ3MQf0fPw29Y57rLnfw9urhER5Ft0
 4/1j4lSxKxKa6PtwiHM1RQ2ZJdj4/bCZvX0YzYEHgakJPc2trzwtLz0J1X2ZtnOnpljpHJT7vdM
 ScgvNPa4jDHTOrivPh0XeRp4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 84c2175a320d2d4c;
	Tue, 01 Dec 2026 18:39:55 +0000
X-Mizu-Trace-ID: 84c2175a320d2d4c
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c35549daeaso349e87.0
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 10:39:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/wNm6p29vb0DKCK6/1AoFbT55DA4cz7rT4DLI7s69E1uikHjvLD5S7Ft5KyCX0EI8oSL8BJc=@lists.linux.dev
X-Gm-Message-State: APuU4Z8U/GRDDRkXMMtOvOQjItjwCqPcKH1HDg/gz1p/9gzt/GQPEJ8D
	Tx+dvY+iVOUOIOnzpb410nczxHqqQsf+OyOdVkeh+0iVk2P7sekFRK4bTAb+8BAzmEym3wjMnsp
	gWw9Lr4S7BDZ11tVnljkaOYZwpCbTKy0F0NgqWNib
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1353275e87.5.1796150389585; Tue, 01 Dec 2026
 10:39:49 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-9-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-9-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 18:39:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
X-Gm-Features: Aa3M54re0fhl46CHOrOPVvDfgEa2OEcUR4gLQBQfgYNywCGxgB2Q_ODgskSF9wk
Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 14:26, Steven Price <steven.price@arm.com> wrote:
>
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
>
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
