Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510655;
	b=L2/h5maMlrtUzwN1wit1Fzo8skz1YHT46/TxKMmJDmNa/DExALEMr7QV/dyy6OZQ6JT7
	 yTy4x+MKTUaZ+S2j52kkvHLZIq8PQl3/AfkgMjNL1tvGxOimkVre4rjMDxsDB+0pXkfPn
	 pcs5N0aqVqSpBMkDP1eHZ9TT3r7JY15vqMEE7pL4qHFxL1wwiI7mj22G7jvDLWzyK6/tc
	 K1kPC9ThisF+H/Ou/YqZ+S9esfwhbxBpJenMWP7vXfGAWYTa3qxX6WXM4i5hBGIkE7c6r
	 3cEPEhqXLQlKJF/WZfZKcKyVuuUubk5RP+md1LMzxoH7mRp0cIM5oja2lNs+7opxgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=F/WSWS2lO35sN9tv8zFVE5OUYqd0Ven07uO1BrrKOxA=;
	b=AJXGI3hXAZNVBogEvbZyhqdmyslDsuDrC72hjaL2jNlm5lE0BQqHI+RGQ/ItRvKUlHuY
	 ROl3MPiPIOt01p5SoVIK3nbmEVqz++NHdOG0xaesflX76B07XnJJOxhnc0PEPceoaI325
	 Wm52w3j6hdN6qzguYqmEdgM76ZbdRU2XnYtdtGKnwqJmupjQSeDTAarQnSGS6fP1s/oUv
	 Aphh8T+TQq6TddIxTMXCeAQewWKc3KjeJDSA1/JA70URXQOdcpneOp8x3YNf2bDT9VzLW
	 izcNNio2x/FC+xDv1Ux9QTV7MuYxMEcE7hsccs6mc8YJ0H4d9eQ6TZMlzI+2tMSG/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsKr3P3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ABC606A31F;
	Sat,  5 Dec 2026 22:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsKr3P3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61041F0092B;
	Sat,  5 Dec 2026 22:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796510655;
	bh=F/WSWS2lO35sN9tv8zFVE5OUYqd0Ven07uO1BrrKOxA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=VsKr3P3eNOZ6UKuEgmPCCmCtFXvK/BO5lDcIRYsDxYcjA7JzyTId3CYnMWy9F4lSC
	 q82PMvwcUJKOfcPzvrRxRqic+idMr3nLyZb4VAs//Ba+GdgU6qU0dm/YrGZjj2bQdx
	 WEc7gaIgwULEamiL+zRv/Dl0v/8YdD6Dr+zXl3/tQLWSodSqKr1LW1GhV1pfrFHP9L
	 qqJtum9vXyIsVVu5HEfDxXiPg8VQ04l0mYC2CeOCwQkofPetWNMwTYYKjp47A8x5Lt
	 4ncmtH/Xs6C/PqwKMpMmFEj1S9K7voFcVvsnsmAwYSNFFHREjY9LMsi4fZOZre8efy
	 wPqperwMnWxYQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, Raghavendra
 Rao Ananta <rananta@google.com>, Stefan Teodorescu <fane@google.com>,
 stable@vger.kernel.org, Damiano Melotti <melotti@google.com>
Subject: Re: [PATCH 1/4] KVM: arm64: vgic-its: Bound PINTID during ITE table
 restore
In-Reply-To: <20261204175740.2153746-2-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
 <20261204175740.2153746-2-pbonzini@redhat.com>
Date: Sat, 05 Dec 2026 23:44:12 +0100
Message-ID: <87o6azl54z.ffs@fw13>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 04 2026 at 18:57, Paolo Bonzini wrote:
> From: Raghavendra Rao Ananta <rananta@google.com>
> Fix this by validating the upper bound of lpi_id against max_lpis_propbaser()
> in vgic_its_restore_ite(), mirroring the check in vgic_its_cmd_handle_mapi().
>
> Fixes: eff484e0298d ("KVM: arm64: vgic-its: ITT save and restore")
> Reported-by: Stefan Teodorescu <fane@google.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
> Signed-off-by: Damiano Melotti <melotti@google.com>
> Signed-off-by: Marc Zyngier <maz@kernel.org>
> ---

Seriously?

You are around long enough that you should know by now that you have to
add your own Signed-off-by on any patch you transport.

Can you get your act together after all those years perhaps?

Thanks,

        tglx
